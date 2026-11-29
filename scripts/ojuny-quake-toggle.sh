#!/usr/bin/env bash
set -euo pipefail

appid="${1:?app id is required}"
title="${2:-none}"
shift 2
command="${*:-}"
log="${XDG_RUNTIME_DIR:-/tmp}/ojuny-quake-toggle.log"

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

read -r id x my < <(timeout 10 mmsg watch focusing-client 2>/dev/null |
  jq -r --unbuffered --arg appid "$appid" --argjson monitors "$monitors" '
    select(.appid == $appid) |
    . as $client |
    ($monitors.monitors[] | select(.name == $client.monitor)) as $mon |
    "\($client.id) \($client.x) \($mon.y)"' |
  head -n 1 || true) || true
[ -n "${id:-}" ] && [ -n "${x:-}" ] && [ -n "${my:-}" ] || exit 0

logline "move x=$x y=$((my + 10))"
mmsg dispatch "movewin,$x,$((my + 10))" "client,$id" >/dev/null 2>&1 || true
