#!/usr/bin/env bash
set -euo pipefail

appid="${1:?app id is required}"
title="${2:-none}"
shift 2
command="${*:-}"
log="${XDG_RUNTIME_DIR:-/tmp}/ojuny-quake-toggle.log"
delay="${OJUNY_QUAKE_DELAY_MS:-50}"

logline() {
  printf '%s %s\n' "$(date +%H:%M:%S)" "$*" >>"$log" 2>/dev/null || true
}

focused="$(mmsg get focusing-client 2>/dev/null | jq -r '.monitor // empty' 2>/dev/null || true)"
if [ -z "$focused" ]; then
  focused="$(mmsg get all-monitors 2>/dev/null | jq -r '.monitors[] | select(.active == true) | .name' 2>/dev/null | head -n 1 || true)"
fi
[ -n "$focused" ] || exit 1

visible_count() {
  mmsg get all-clients 2>/dev/null |
    jq -r --arg appid "$appid" '[.clients[] | select(.appid == $appid and .is_visible == true)] | length' 2>/dev/null ||
    printf 0
}

client_json() {
  mmsg get all-clients 2>/dev/null |
    jq -c --arg appid "$appid" '.clients[] | select(.appid == $appid and .is_visible == true)' 2>/dev/null |
    head -n 1 || true
}

wait_client() {
  timeout 2 mmsg watch all-clients 2>/dev/null |
    jq -c --unbuffered --arg appid "$appid" '.clients[]? | select(.appid == $appid and .is_visible == true)' |
    head -n 1 || true
}

if [ "$(visible_count)" -gt 0 ]; then
  mmsg dispatch "toggle_named_scratchpad,$appid,$title,$command" >/dev/null
  exit 0
fi

mmsg dispatch "toggle_named_scratchpad,$appid,$title,$command" >/dev/null
client="$(wait_client)"
[ -n "$client" ] || exit 0
monitor="$(printf '%s' "$client" | jq -r '.monitor // empty')"
[ -n "$monitor" ] || exit 0
logline "target=$focused client_monitor=$monitor"

if [ "$delay" -gt 0 ] 2>/dev/null; then
  sleep "$(printf '%d.%03d' "$((delay / 1000))" "$((delay % 1000))")"
fi

client="$(client_json)"
[ -n "$client" ] || exit 0
monitor="$(printf '%s' "$client" | jq -r '.monitor // empty')"
id="$(printf '%s' "$client" | jq -r '.id // empty')"
width="$(printf '%s' "$client" | jq -r '.width // 0')"
[ -n "$monitor" ] && [ -n "$id" ] && [ "$width" -gt 0 ] || exit 0
logline "settled monitor=$monitor width=$width"

if [ "$monitor" != "$focused" ]; then
  logline "scratchpad on $monitor, expected $focused; not moving"
  exit 0
fi

geometry="$(mmsg get monitor "$focused" 2>/dev/null || true)"
if [ -z "$geometry" ]; then
  geometry="$(mmsg get all-monitors 2>/dev/null | jq -c --arg name "$focused" '.monitors[] | select(.name == $name)' 2>/dev/null || true)"
fi

mx="$(printf '%s' "$geometry" | jq -r '.x // 0')"
my="$(printf '%s' "$geometry" | jq -r '.y // 0')"
mw="$(printf '%s' "$geometry" | jq -r '.width // 0')"

[ "$mw" -gt 0 ] || exit 0

x=$((mx + (mw - width) / 2))
y=$((my + 10))
for _ in 1 2 3; do
  mmsg dispatch "movewin,$x,$y" "client,$id" >/dev/null 2>&1 || true
  client="$(client_json)"
  id="$(printf '%s' "$client" | jq -r '.id // empty')"
  current_x="$(printf '%s' "$client" | jq -r '.x // -1')"
  current_y="$(printf '%s' "$client" | jq -r '.y // -1')"
  logline "movewin x=$x y=$y current_x=$current_x current_y=$current_y"
  if [ "$current_x" -eq "$x" ] && [ "$current_y" -eq "$y" ]; then
    break
  fi
  [ -n "$id" ] || exit 0
  sleep 0.005
done
