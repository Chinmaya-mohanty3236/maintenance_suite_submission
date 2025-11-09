#!/bin/bash
# Author: Chinmaya Kumar Mohanty
# Capstone Project - Assignment 5 (Linux)
# log_monitor.sh - monitor system logs for keywords and optionally follow
# Usage: ./log_monitor.sh [log_file] [keywords] [--follow]
# Defaults: log_file=/var/log/syslog (or /var/log/messages), keywords="error|fail|critical"

set -euo pipefail

LOG_FILE="${1:-/var/log/syslog}"
KEYWORDS="${2:-error|fail|critical}"
FOLLOW=false
if [ "${3:-}" = "--follow" ]; then
    FOLLOW=true
fi

# If default syslog doesn't exist, try /var/log/messages
if [ ! -f "$LOG_FILE" ]; then
    if [ -f /var/log/messages ]; then
        LOG_FILE="/var/log/messages"
    else
        echo "Log file not found: $LOG_FILE"
        exit 1
    fi
fi

echo "Scanning $LOG_FILE for keywords: $KEYWORDS"
OUTFILE="$HOME/log_alerts_$(date +'%Y-%m-%d').txt"
grep -E -i "$KEYWORDS" "$LOG_FILE" > "$OUTFILE" || true

if [ -s "$OUTFILE" ]; then
    echo "⚠️  Alerts found and saved to $OUTFILE"
else
    echo "✅ No matching log entries found (output file: $OUTFILE)"
fi

if [ "$FOLLOW" = true ]; then
    echo "Following $LOG_FILE for new matches (press Ctrl+C to stop)..."
    # Use tail -F and filter with grep --line-buffered
    tail -F "$LOG_FILE" | grep --line-buffered -E -i "$KEYWORDS"
fi
