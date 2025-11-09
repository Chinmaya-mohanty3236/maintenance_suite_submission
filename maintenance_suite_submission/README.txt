# Maintenance Suite - Assignment 5
# Author: Chinmaya Kumar Mohanty
# Capstone Project - Assignment 5 (Linux)


## Files
- backup.sh           : Automated backup of a directory (creates timestamped tar.gz)
- update_cleanup.sh   : Detects package manager (apt/dnf/yum) and performs updates + cleanup
- log_monitor.sh      : Scans system logs for keywords and can follow live updates
- maintenance_suite.sh: Menu-driven script to run the above utilities
- submission.zip      : ZIP containing the scripts (this archive)

## Usage
1. Make scripts executable:
   chmod +x *.sh

2. Run the menu:
   ./maintenance_suite.sh

Notes:
- `update_cleanup.sh` uses sudo and must be run with privileges (the menu will prompt for sudo).
- Default backup source is `$HOME/Documents`. Provide custom paths as needed.
- Default log file is `/var/log/syslog`. On some distros it may be `/var/log/messages`.

## Author
Chinmaya Kumar Mohanty
