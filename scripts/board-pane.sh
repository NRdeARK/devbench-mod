#!/bin/sh
while :; do
    printf '\033[2J\033[H'
    board ls
    status=$?
    if [ "$status" -ne 0 ]; then
        printf '%s board ls failed (exit %s)\n' "$(date '+%Y-%m-%dT%H:%M:%S%z')" "$status" >&2
    fi
    sleep 2
done
