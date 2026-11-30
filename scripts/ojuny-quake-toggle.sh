#!/usr/bin/env bash
set -euo pipefail

appid="${1:?app id is required}"
title="${2:-none}"
widthPct="${3:?width percentage is required}"
heightPct="${4:?height percentage is required}"
shift 4
command="${*:-}"
log="${XDG_RUNTIME_DIR:-/tmp}/ojuny-quake-toggle.log"

case "$widthPct" in
  '' | *[!0-9]*) exit 1 ;;
esac
case "$heightPct" in
  '' | *[!0-9]*) exit 1 ;;
esac

logline() {
  printf '%s %s\n' "$(date +%H:%M:%S)" "$*" >>"$log" 2>/dev/null || true
}

clients="$(mmsg get all-clients 2>/dev/null || true)"
visible="$(printf '%s' "$clients" |
  jq -r --arg appid "$appid" \
    '[.clients[] | select(.appid == $appid and .is_visible == true)] | length' 2>/dev/null ||
  printf 0)"

monitors="$(mmsg get all-monitors 2>/dev/null || true)"
[ -n "$monitors" ] || exit 1

if [ "$visible" -gt 0 ]; then
  current="$(printf '%s' "$monitors" |
    jq -r '[.monitors[] | select(.active == true) | .name] | first // empty' 2>/dev/null ||
    true)"
  [ -n "$current" ] || exit 1

  shown="$(printf '%s' "$clients" |
    jq -r --arg appid "$appid" --arg mon "$current" \
      '[.clients[] | select(.appid == $appid and .is_visible == true and .monitor == $mon)] | length' 2>/dev/null ||
    printf 0)"

  if [ "$shown" -gt 0 ]; then
    logline "hide on $current"
    mmsg dispatch "toggle_named_scratchpad,$appid,$title,$command" >/dev/null
    exit 0
  fi

  logline "summon from another monitor"
else
  logline "spawn"
fi

mmsg dispatch "toggle_named_scratchpad,$appid,$title,$command" >/dev/null

read -r id x my width height < <(timeout 10 mmsg watch focusing-client 2>/dev/null |
  jq -r --unbuffered --arg appid "$appid" \
    --argjson wpct "$widthPct" --argjson hpct "$heightPct" \
    --argjson monitors "$monitors" '
    select(.appid == $appid) |
    . as $client |
    ($monitors.monitors[] | select(.name == $client.monitor)) as $mon |
    (($mon.width * $wpct / 100) | floor) as $w |
    (($mon.height * $hpct / 100) | floor) as $h |
    (($mon.x + (($mon.width - $w) / 2)) | floor) as $x |
    "\($client.id) \($x) \($mon.y) \($w) \($h)"' |
  head -n 1 || true) || true
[ -n "${id:-}" ] && [ -n "${x:-}" ] && [ -n "${my:-}" ] && [ -n "${width:-}" ] && [ -n "${height:-}" ] || exit 0

logline "resize ${width}x${height} move x=$x y=$((my + 10))"
mmsg dispatch "resizewin,$width,$height" "client,$id" >/dev/null 2>&1 || true
mmsg dispatch "movewin,$x,$((my + 10))" "client,$id" >/dev/null 2>&1 || true
