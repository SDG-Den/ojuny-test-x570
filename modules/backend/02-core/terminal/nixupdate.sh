#!/usr/bin/env bash

clear

flakepath="$OJUNY_REPO_PATH"

sudo echo "rebuilding configuration $(hostname) using path $flakepath"
git -C $flakepath pull

sudo ojuny rebuild

if mmsg get cursorpos; then
    dms kill
    mmsg dispatch spawn_shell,dms run --session
fi
