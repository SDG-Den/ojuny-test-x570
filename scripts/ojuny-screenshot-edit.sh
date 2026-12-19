#!/usr/bin/env bash
set -euo pipefail

mode="${1:-region}"
case "$mode" in
  window) exec dms screenshot window --annotate ;;
  *) exec dms screenshot draw ;;
esac
