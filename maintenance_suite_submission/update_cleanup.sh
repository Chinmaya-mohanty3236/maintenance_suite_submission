#!/bin/bash
# Author: Chinmaya Kumar Mohanty
# Capstone Project - Assignment 5 (Linux)
# update_cleanup.sh - update and cleanup packages
# Usage: sudo ./update_cleanup.sh
set -euo pipefail

echo "Detecting package manager..."
if command -v apt >/dev/null 2>&1; then
    echo "Using apt (Debian/Ubuntu)"
    apt update
    apt upgrade -y
    apt autoremove -y
    apt autoclean -y
elif command -v dnf >/dev/null 2>&1; then
    echo "Using dnf (Fedora/CentOS newer)"
    dnf upgrade --refresh -y
    dnf autoremove -y
elif command -v yum >/dev/null 2>&1; then
    echo "Using yum (CentOS/older RHEL)"
    yum update -y
    yum autoremove -y
else
    echo "No supported package manager (apt/dnf/yum) found. Exiting."
    exit 1
fi

echo "System update and cleanup completed."

