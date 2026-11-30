#!/usr/bin/env bash
set -euo pipefail

toggle="$1"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin"

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

export STATE="$work/state"
mkdir -p "$STATE"
printf '0\n' >"$STATE/visible"
printf 'eDP-1\n' >"$STATE/monitor"

cat >"$work/bin/mmsg" <<STUB
#!${BASH:-/usr/bin/env bash}
set -euo pipefail
printf '%s\n' "\$*" >>"\$MMSG_LOG"
case "\$*" in
  "get cursorpos")
    printf '{"x":960,"y":540,"monitor":"eDP-1"}\n'
    ;;
  "get all-clients")
    if [ "\$(cat "\$STATE/visible")" = "1" ]; then
      printf '{"clients":[{"id":42,"appid":"org.ojuny.quake","monitor":"%s","is_visible":true,"is_focused":true,"width":1344,"height":572,"x":288,"y":260}]}\n' "\$(cat "\$STATE/monitor")"
    else
      printf '{"clients":[]}\n'
    fi
    ;;
  "watch focusing-client")
    if [ "\$(cat "\$STATE/visible")" = "1" ]; then
      printf '{"id":42,"appid":"org.ojuny.quake","monitor":"%s","is_visible":true,"is_focused":true,"width":1344,"height":572,"x":288,"y":260}\n' "\$(cat "\$STATE/monitor")"
    fi
    ;;
  "get all-monitors")
    printf '{"monitors":[{"name":"eDP-1","x":0,"y":0,"width":1920,"height":1080,"active":true}]}\n'
    ;;
  "dispatch toggle_named_scratchpad,org.ojuny.quake,none,ghostty --class=org.ojuny.quake")
    printf '1\n' >"\$STATE/visible"
    ;;
  "dispatch movewin,"* | "dispatch resizewin,"*)
    ;;
  *)
    printf 'unexpected mmsg call: %s\n' "\$*" >&2
    exit 1
    ;;
esac
STUB
chmod +x "$work/bin/mmsg"
export PATH="$work/bin:$PATH"
export MMSG_LOG="$work/mmsg.log"

bash "$toggle" org.ojuny.quake none 70 55 "ghostty --class=org.ojuny.quake" ||
  fail "the quake toggle failed"
grep -qx 'dispatch toggle_named_scratchpad,org.ojuny.quake,none,ghostty --class=org.ojuny.quake' "$MMSG_LOG" ||
  fail "the quake scratchpad was not toggled"
grep -qx 'dispatch resizewin,1344,594 client,42' "$MMSG_LOG" ||
  fail "the quake window was not resized"
grep -qx 'dispatch movewin,288,10 client,42' "$MMSG_LOG" ||
  fail "the quake window was not positioned at the top of its monitor"
if grep -qx 'get cursorpos' "$MMSG_LOG"; then
  fail "a cold spawn queried the cursor monitor"
fi

printf 'ok: the quake terminal is resized and positioned at the top of its monitor\n'
