#!/usr/bin/env bash

set -euo pipefail

if [ ! -r /etc/ojuny/ojunyoverview ]; then
  echo "missing /etc/ojuny/ojunyoverview" >&2
  exit 1
fi
# shellcheck source=/dev/null
source /etc/ojuny/ojunyoverview

val="${1:-}"

case "${TYPE:-}" in
    overview)
    mmsg dispatch toggleoverview
    ;;
    jumpmode)
    mmsg dispatch togglejump
    ;;
    workspaces)
    mmsg dispatch toggleworkspaceoverview,"$WORKSPACE_TYPE"
    ;;
    overcircle)
    case $val in
        prev)
        if [ "$OVERCIRCLE_TYPE" == "current" ]; then
          mmsg dispatch overcircle,current_prev
        else
          mmsg dispatch overcircle,prev
        fi
        ;;
        *)
        if [ "$OVERCIRCLE_TYPE" == "current" ]; then
          mmsg dispatch overcircle,current_next
        else
          mmsg dispatch overcircle,next
        fi
        ;;
    esac
    ;;
    switcher)
        case $val in
        prev)
        if [ "$SWITCHER_TYPE" == "current" ]; then
          mmsg dispatch switcher,prev
        elif [ "$SWITCHER_TYPE" == "all_tag" ]; then
          mmsg dispatch switcher,all_tag_prev
        else
          mmsg dispatch switcher,all_prev
        fi
        ;;
        *)
        if [ "$SWITCHER_TYPE" == "current" ]; then
          mmsg dispatch switcher,next
        elif [ "$SWITCHER_TYPE" == "all_tag" ]; then
          mmsg dispatch switcher,all_tag_next
        else
          mmsg dispatch switcher,all_next
        fi
        ;;
    esac
    ;;
    *)
    mmsg dispatch toggleoverview
    ;;
esac