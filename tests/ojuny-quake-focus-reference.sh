#!/usr/bin/env bash


FOCUS=""
mmsg dispatch toggle_named_scratchpad,org.ojuny.quake
FOCUS_MON=$(mmsg get focusing-client | jq -r '.monitor')
MON_Y=$(mmsg get monitor $FOCUS_MON | jq -r ".y")


while [ "$FOCUS" != "org.ojuny.quake" ]; do
	FOCUS=$(mmsg get focusing-client | jq -r '.appid')
done
FOCUS_ID=$(mmsg get focusing-client | jq -r '.id')
FOCUS_X=$(mmsg get focusing-client | jq -r '.x')

mmsg dispatch movewin,$FOCUS_X,$((MON_Y + 10)) client,$FOCUS_ID
