#!/usr/bin/env bash

pid=$(swaymsg -t get_tree | \
    jq -r '.. | select(.type?) | select(.focused == true) | .pid // empty' | \
    head -n1)

if [[ "$pid" =~ ^[0-9]+$ ]]; then
    kill -9 "$pid"
else
    notify-send "Sway" "Could not determine focused window PID"
fi
