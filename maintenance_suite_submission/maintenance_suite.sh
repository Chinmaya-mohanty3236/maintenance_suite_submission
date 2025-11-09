#!/bin/bash
# Author: Chinmaya Kumar Mohanty
# Capstone Project - Assignment 5 (Linux)
# maintenance_suite.sh - menu to run maintenance scripts
# Place this script in the same directory as backup.sh, update_cleanup.sh, log_monitor.sh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

while true; do
    cat <<'MENU'
===============================
  SYSTEM MAINTENANCE SUITE
===============================
1) Backup System
2) Update & Clean System
3) Monitor Logs (scan)
4) Monitor Logs (follow)
5) Run all (backup -> update -> scan logs)
6) Exit
===============================
MENU
    read -rp "Choose an option [1-6]: " choice
    case "$choice" in
        1)
            read -rp "Enter source dir (default: $HOME/Documents): " src
            src="${src:-$HOME/Documents}"
            read -rp "Enter destination dir (default: $HOME/backup): " dest
            dest="${dest:-$HOME/backup}"
            bash "$SCRIPT_DIR/backup.sh" "$src" "$dest"
            ;;
        2)
            echo "This will run system package updates. You may be prompted for your sudo password."
            sudo bash "$SCRIPT_DIR/update_cleanup.sh"
            ;;
        3)
            read -rp "Enter log file (default: /var/log/syslog): " logfile
            logfile="${logfile:-/var/log/syslog}"
            read -rp "Enter keywords (regex ORed, default: error|fail|critical): " keywords
            keywords="${keywords:-error|fail|critical}"
            bash "$SCRIPT_DIR/log_monitor.sh" "$logfile" "$keywords"
            ;;
        4)
            read -rp "Enter log file (default: /var/log/syslog): " logfile
            logfile="${logfile:-/var/log/syslog}"
            read -rp "Enter keywords (default: error|fail|critical): " keywords
            keywords="${keywords:-error|fail|critical}"
            bash "$SCRIPT_DIR/log_monitor.sh" "$logfile" "$keywords" --follow
            ;;
        5)
            echo "Running full maintenance: backup -> update -> scan logs"
            bash "$SCRIPT_DIR/backup.sh"
            sudo bash "$SCRIPT_DIR/update_cleanup.sh"
            bash "$SCRIPT_DIR/log_monitor.sh"
            ;;
        6)
            echo "Goodbye."
            exit 0
            ;;
        *)
            echo "Invalid option. Try again."
            ;;
    esac
    echo
    read -rp "Press Enter to return to menu..." _dummy
done
