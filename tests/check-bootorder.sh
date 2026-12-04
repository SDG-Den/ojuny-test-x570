#!/usr/bin/env bash
# Exercise modules/backend/01-system/bootorder.sh against fake firmware state.
set -uo pipefail

SCRIPT="${SCRIPT:-$(dirname "$0")/../modules/backend/01-system/bootorder.sh}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/bin" "$WORK/state"
export SIM_STATE="$WORK/state"
export PATH="$WORK/bin:$PATH"
export OJUNY_BOOT_MOUNT=/boot
export OJUNY_RECOVERY_FILE="$WORK/recovery.efi"
touch "$OJUNY_RECOVERY_FILE"

OJUNY_UUID="11111111-1111-1111-1111-111111111111"
WIN_UUID="22222222-2222-2222-2222-222222222222"
LINUX_UUID="33333333-3333-3333-3333-333333333333"
USB_UUID="44444444-4444-4444-4444-444444444444"
FW_UUID="55555555-5555-5555-5555-555555555555"
STALE_UUID="66666666-6666-6666-6666-666666666666"

cat >"$WORK/bin/findmnt" <<'EOF'
#!/bin/sh
printf '/dev/sda3\n'
EOF

cat >"$WORK/bin/lsblk" <<'EOF'
#!/bin/sh
case "$*" in
*PKNAME*) printf 'sda\n' ;;
*PARTN*) printf '3\n' ;;
esac
EOF

cat >"$WORK/bin/blkid" <<EOF
#!/bin/sh
printf '%s\n' "$OJUNY_UUID"
EOF

cat >"$WORK/bin/efibootmgr" <<'EOF'
#!/bin/sh
state="$SIM_STATE"
case "${1:-}" in
-v)
    printf 'BootCurrent: 0000\n'
    printf 'BootOrder: %s\n' "$(cat "$state/order")"
    cat "$state/entries"
    ;;
"")
    printf 'BootCurrent: 0000\n'
    printf 'BootOrder: %s\n' "$(cat "$state/order")"
    ;;
-o)
    for number in $(printf '%s' "$2" | tr ',' ' '); do
        if ! grep -q "^Boot$number" "$state/entries"; then
            printf 'entry %s does not exist\n' "$number" >&2
            exit 1
        fi
    done
    printf '%s\n' "$2" >"$state/order"
    printf '%s\n' "$2" >>"$state/order_writes"
    ;;
-c)
    printf '%s\n' "$*" >>"$state/creates"
    ;;
esac
EOF
chmod +x "$WORK/bin/findmnt" "$WORK/bin/lsblk" "$WORK/bin/blkid" "$WORK/bin/efibootmgr"

declare -A LABEL NUMBER PATH_OF
LABEL[O]="Linux Boot Manager"
PATH_OF[O]="HD(1,GPT,$OJUNY_UUID,0x800,0x100000)/File(\\EFI\\systemd\\systemd-bootx64.efi)"
NUMBER[O]=0000
LABEL[R]="Ojuny Recovery"
PATH_OF[R]="HD(1,GPT,$OJUNY_UUID,0x100800,0x40000)/File(\\EFI\\ojuny\\recovery\\ojuny-recovery.efi)"
NUMBER[R]=0001
LABEL[W]="Windows Boot Manager"
PATH_OF[W]="HD(2,GPT,$WIN_UUID,0x800,0x64000)/File(\\EFI\\Microsoft\\Boot\\bootmgfw.efi)"
NUMBER[W]=0002
LABEL[L]="Ubuntu"
PATH_OF[L]="HD(3,GPT,$LINUX_UUID,0x800,0x100000)/File(\\EFI\\ubuntu\\shimx64.efi)"
NUMBER[L]=0003
LABEL[U]="UEFI: SanDisk"
PATH_OF[U]="USB(0,0)/HD(1,GPT,$USB_UUID,0x800,0x1000)/File(\\EFI\\BOOT\\BOOTX64.EFI)"
NUMBER[U]=0004
LABEL[N]="UEFI: PXE"
PATH_OF[N]="MAC(44332211,1)/IPv4(0.0.0.0,0,0)"
NUMBER[N]=0005
LABEL[X]="Firmware Update"
PATH_OF[X]="HD(4,GPT,$FW_UUID,0x800,0x1000)/File(\\EFI\\firmware\\update.efi)"
NUMBER[X]=0006
LABEL[S]="Ojuny Recovery"
PATH_OF[S]="HD(2,GPT,$STALE_UUID,0x800,0x40000)/File(\\EFI\\ojuny\\recovery\\ojuny-recovery.efi)"
NUMBER[S]=0007
LABEL[F]="Fallback Linux Boot Manager"
PATH_OF[F]="HD(1,GPT,$OJUNY_UUID,0x120000,0x40000)/File(\\EFI\\systemd\\systemd-boot-fallbackx64.efi)"
NUMBER[F]=0008

FAILED=0

fail() {
	printf 'FAIL: %s\n' "$*" >&2
	FAILED=$((FAILED + 1))
}

numbers_of() {
	local tokens="$1" result="" index token
	for ((index = 0; index < ${#tokens}; index++)); do
		token="${tokens:$index:1}"
		result="${result:+$result,}${NUMBER[$token]}"
	done
	printf '%s' "$result"
}

tokens_of() {
	local order="$1" result="" number token
	for number in ${order//,/ }; do
		for token in O R W L U N X S F; do
			if [ "${NUMBER[$token]}" = "$number" ]; then
				result="$result$token"
				break
			fi
		done
	done
	printf '%s' "$result"
}

run_scenario() {
	local name="$1" tokens="$2" expected="$3" recovery="${4:-true}" expect_create="${5:-false}"
	local index token

	: >"$WORK/state/entries"
	: >"$WORK/state/creates"
	: >"$WORK/state/order_writes"
	for ((index = 0; index < ${#tokens}; index++)); do
		token="${tokens:$index:1}"
		printf 'Boot%s* %s\t%s\n' "${NUMBER[$token]}" "${LABEL[$token]}" "${PATH_OF[$token]}" \
			>>"$WORK/state/entries"
	done
	numbers_of "$tokens" >"$WORK/state/order"

	printf '%s: ' "$name"
	OJUNY_RECOVERY_ENABLED="$recovery" bash "$SCRIPT" >/dev/null
	local actual
	actual="$(tokens_of "$(cat "$WORK/state/order")")"
	if [ "$actual" = "$expected" ]; then
		printf '%s\n' "$actual"
	else
		printf '%s (expected %s)\n' "$actual" "$expected"
		fail "expected $expected, got $actual"
	fi

	if [ "$expect_create" = "true" ] && [ ! -s "$WORK/state/creates" ]; then
		fail "expected a firmware entry to be created"
	fi

	local position external
	for ((position = 0; position < ${#tokens}; position++)); do
		external="${tokens:$position:1}"
		case "$external" in
		U | N | X | S)
			[ "${actual:$position:1}" = "$external" ] ||
				fail "$external moved from position $((position + 1))"
			;;
		esac
	done

	: >"$WORK/state/order_writes"
	: >"$WORK/state/creates"
	OJUNY_RECOVERY_ENABLED="$recovery" bash "$SCRIPT" >/dev/null
	[ ! -s "$WORK/state/order_writes" ] || fail "second run reordered again"
	[ "$(tokens_of "$(cat "$WORK/state/order")")" = "$expected" ] || fail "order changed on second run"
}

all_entries() {
	local tokens="$1" index token seen=" "
	for ((index = 0; index < ${#tokens}; index++)); do
		token="${tokens:$index:1}"
		case "$seen" in
		*" $token "*) continue ;;
		esac
		seen="$seen$token "
		printf 'Boot%s* %s\t%s\n' "${NUMBER[$token]}" "${LABEL[$token]}" "${PATH_OF[$token]}"
	done
}

run_install_scenario() {
	local name="$1" previous="$2" current="$3" expected="$4" recovery="${5:-false}" stale="${6:-}"
	local entries actual position external

	entries="$(all_entries "$previous$current")"
	printf '%s\n' "$entries" >"$WORK/state/entries"
	: >"$WORK/state/creates"
	: >"$WORK/state/order_writes"
	if [ -n "$stale" ]; then
		printf '%s,%s\n' "$(numbers_of "$current")" "$stale" >"$WORK/state/order"
	else
		numbers_of "$current" >"$WORK/state/order"
	fi
	{
		printf 'BootCurrent: 0000\n'
		if [ -n "$stale" ]; then
			printf 'BootOrder: %s,%s\n' "$(numbers_of "$previous")" "$stale"
		else
			printf 'BootOrder: %s\n' "$(numbers_of "$previous")"
		fi
		printf '%s\n' "$entries"
	} >"$WORK/state/previous"

	printf '%s: ' "$name"
	OJUNY_BOOTORDER_MODE=install \
		OJUNY_RECOVERY_ENABLED="$recovery" \
		OJUNY_BOOTORDER_PREVIOUS="$WORK/state/previous" \
		bash "$SCRIPT" >/dev/null
	actual="$(tokens_of "$(cat "$WORK/state/order")")"
	if [ "$actual" = "$expected" ]; then
		printf '%s\n' "$actual"
	else
		printf '%s (expected %s)\n' "$actual" "$expected"
		fail "expected $expected, got $actual"
	fi

	: >"$WORK/state/order_writes"
	OJUNY_BOOTORDER_MODE=install \
		OJUNY_RECOVERY_ENABLED="$recovery" \
		OJUNY_BOOTORDER_PREVIOUS="$WORK/state/previous" \
		bash "$SCRIPT" >/dev/null
	[ ! -s "$WORK/state/order_writes" ] || fail "second install run reordered again"
	[ "$(tokens_of "$(cat "$WORK/state/order")")" = "$expected" ] || fail "order changed on second run"
}

run_missing_scenario() {
	local name="$1" order_tokens="$2" entries_tokens="$3" expected="$4" recovery="${5:-true}"
	local entries actual output

	entries="$(all_entries "$entries_tokens")"
	printf '%s\n' "$entries" >"$WORK/state/entries"
	: >"$WORK/state/creates"
	: >"$WORK/state/order_writes"
	numbers_of "$order_tokens" >"$WORK/state/order"

	printf '%s: ' "$name"
	output="$(OJUNY_RECOVERY_ENABLED="$recovery" bash "$SCRIPT" 2>&1)"
	actual="$(tokens_of "$(cat "$WORK/state/order")")"
	if [ "$actual" = "$expected" ]; then
		printf '%s\n' "$actual"
	else
		printf '%s (expected %s)\n' "$actual" "$expected"
		fail "expected $expected, got $actual"
	fi
	grep -qF "Ojuny entries missing from BootOrder" <<<"$output" ||
		fail "$name did not report the missing Ojuny entry"

	: >"$WORK/state/order_writes"
	OJUNY_RECOVERY_ENABLED="$recovery" bash "$SCRIPT" >/dev/null
	[ ! -s "$WORK/state/order_writes" ] || fail "second run reordered again"
	[ "$(tokens_of "$(cat "$WORK/state/order")")" = "$expected" ] || fail "order changed on second run"
}

run_stale_scenario() {
	local name="$1" order_tokens="$2" stale="$3" expected="$4" recovery="${5:-true}"
	local entries actual

	entries="$(all_entries "$order_tokens")"
	printf '%s\n' "$entries" >"$WORK/state/entries"
	: >"$WORK/state/creates"
	: >"$WORK/state/order_writes"
	printf '%s,%s\n' "$(numbers_of "$order_tokens")" "$stale" >"$WORK/state/order"

	printf '%s: ' "$name"
	OJUNY_RECOVERY_ENABLED="$recovery" bash "$SCRIPT" 2>"$WORK/stderr" >/dev/null
	actual="$(tokens_of "$(cat "$WORK/state/order")")"
	if [ "$actual" = "$expected" ]; then
		printf '%s\n' "$actual"
	else
		printf '%s (expected %s)\n' "$actual" "$expected"
		fail "expected $expected, got $actual"
	fi
	grep -qF "dropping missing entries: $stale" "$WORK/stderr" ||
		fail "stale entry $stale was not reported"

	: >"$WORK/state/order_writes"
	OJUNY_RECOVERY_ENABLED="$recovery" bash "$SCRIPT" >/dev/null 2>&1
	[ ! -s "$WORK/state/order_writes" ] || fail "second run reordered again"
	[ "$(tokens_of "$(cat "$WORK/state/order")")" = "$expected" ] || fail "order changed on second run"
}

run_scenario "windows, ojuny, recovery" WOR ORW
run_scenario "usb, windows, ojuny, recovery" UWOR UORW
run_scenario "windows, usb, ojuny, recovery" WUOR OURW
run_scenario "already correct" ORWU ORWU
run_scenario "recovery before ojuny" ROW ORW
run_scenario "ojuny, windows, recovery" OWR ORW
run_scenario "ubuntu, windows, ojuny, recovery, usb, pxe" LWORUN ORLWUN
run_scenario "usb, windows, recovery, ojuny, pxe" UWRON UORWN
run_scenario "unknown entry between windows and ojuny" WXOR OXRW
run_scenario "recovery disabled, windows, ojuny, usb" WOU OWU false
run_scenario "recovery disabled, already correct" OW OW false
run_scenario "recovery disabled, stale recovery entry" WRO ORW false
run_scenario "ojuny entry missing" WU WU
run_scenario "only ojuny and recovery" RO OR
run_scenario "stale recovery entry on another ESP" WSO OSW true true
run_scenario "usb, ojuny, recovery, ubuntu, windows, pxe" UORLWN UORLWN
run_missing_scenario "ojuny entry present but not in BootOrder" WU OWU OWU
run_missing_scenario "ojuny entry missing with usb present" UW OUW UOW
run_missing_scenario "ojuny and recovery missing from BootOrder" WU ORWU ORWU
run_missing_scenario "recovery disabled, ojuny missing from BootOrder" WU OWU OWU false
run_stale_scenario "stale entry in BootOrder" WOR 2002 ORW
run_stale_scenario "stale entry, recovery disabled" WO 2002 OW false

run_install_scenario "install: new entry at top" UW OUW UOW
run_install_scenario "install: fallback entry after new entry" UW OFUW UOFW
run_install_scenario "install: already above first internal" W OW OW
run_install_scenario "install: entry moved from the middle" UOW OUW UOW
run_install_scenario "install: entry already first" OWU OWU OWU
run_install_scenario "install: no other internal entry" U OU UO
run_install_scenario "install: ojuny entry missing" UW UW UW
run_install_scenario "install: windows first" WU OWU OWU
run_install_scenario "install: recovery on the current ESP" UW ORUW UORW true
run_install_scenario "install: stale entry in firmware" UW OUW UOW false 2002

if [ "$FAILED" -eq 0 ]; then
	printf 'all scenarios passed\n'
else
	printf '%s checks failed\n' "$FAILED" >&2
	exit 1
fi
