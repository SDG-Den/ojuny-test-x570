#!/usr/bin/env bash

DIRECTION="$1"
FINGERS="$2"

FOCUSCLIENT="$(mmsg get focusing-client | jq -r)"

FLOAT=$(echo "$FOCUSCLIENT" | jq -r '.is_floating')
FULLSCREEN=$(echo "$FOCUSCLIENT" | jq -r '.is_fullscreen')
MAXIMIZE=$(echo "$FOCUSCLIENT" | jq -r '.is_maximized')

case "$DIRECTION-$FINGERS" in
    in-3)
    # if fullscreen > de-fullscreen to maximize
    if [ "$FULLSCREEN" == "true" ]; then
        mmsg dispatch togglefullscreen
        MAXSTATE=$(mmsg get focusing-client | jq -r '.is_maximized')
        if [ "$MAXSTATE" == "false" ]; then
            mmsg dispatch togglemaximizescreen
        fi 
    
    # if maximized > de-maximize
    elif [ "$MAXIMIZE" == "true" ]; then
        mmsg dispatch togglemaximizescreen

    # if on a floating window > re-tile
    elif [ "$FLOAT" == "true" ]; then
        mmsg dispatch togglefloating

    # else > quit
    else
        mmsg dispatch smartkillclient
    fi

    ;;
    out-3)
    # if maximized > fullscreen
    if [ "$MAXIMIZE" == "true" ]; then
        mmsg dispatch togglefullscreen
    # if fullscreen > do nothing
    elif [ "$FULLSCREEN" == "true" ]; then
        return 0
    # if normal > maximize
    else
        mmsg dispatch togglemaximize
    fi
    ;;
    in-4)
    # enter workspaceoverview
        mmsg dispatch enterworkspaceoverview,all
    ;;
    out-4)
    # exit workspaceoverview
        mmsg dispatch leaveworkspaceoverview
    ;;
esac