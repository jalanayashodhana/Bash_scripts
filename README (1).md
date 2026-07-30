# Server Monitor

A lightweight Bash script that prints a quick health snapshot of a Linux server: hostname, OS, kernel version, uptime, CPU usage, memory usage, disk usage, and currently logged-in users.

## Project structure

```
server-monitor/
├── monitor.sh      # Main script — run this to print the report
├── config.sh       # Configuration (log/report paths, alert thresholds)
├── logs/           # Intended output location for log files
├── reports/         # Intended output location for saved reports
└── screenshots/    # Screenshots of the tool in action
```

## Requirements

- A Linux system (uses `/etc/os-release`, `top`, `free`, `df`, `who`)
- Standard coreutils plus `bc` (used for the CPU usage calculation)

## Usage

Run the script directly with Bash:

```bash
bash monitor.sh
```

Sample output:

```
====================
Server Monitor System
====================
Host name: myserver
Operating system:
PRETTY_NAME="Ubuntu 24.04 LTS"
Kernal:  6.8.0-generic
Uptime:  up 3 hours, 12 minutes

CPU INFORMATION
------------------
CPU Usage: 12.5%

MEMORY INFORMATION
------------------
MEMORU USAGE: 43.2%

DISK INFORMATION
-----------------
DISK USGE:  61%

LOGED IN USERS
-----------------
user1    pts/0   2026-07-31 09:12
====================
MONITORING COMPLETED
====================
```

## Configuration

`config.sh` defines where logs/reports are written and the alert thresholds the monitor is meant to use:

| Variable | Purpose | Default |
|---|---|---|
| `LOG_FILE` | Path to the log file | `./logs/monitor.log` |
| `REPORT_DIR` | Directory for saved reports | `./reports` |
| `CPU_THRESHOLD` | CPU usage alert threshold (%) | `80` |
| `MEMORY_THRESHOLD` | Memory usage alert threshold (%) | `80` |
| `DISK_THRESHOLD` | Disk usage alert threshold (%) | `80` |

> **Note:** `config.sh` is not currently sourced by `monitor.sh`, so these values aren't applied automatically yet — see [Known Issues](#known-issues) below.

## Known issues

A few rough edges to be aware of / fix before relying on this in production:

- **`config.sh` isn't loaded.** `monitor.sh` never runs `source config.sh`, so thresholds and paths are defined but unused.
- **`monitor.sh` has no shebang line** (`#!/bin/bash`) — always invoke it explicitly with `bash monitor.sh`.
- **Typo on line 13:** `decho` should be `echo` (currently would throw a "command not found" error).
- **Missing multiplication operator** in the memory calculation (`$3/$2  100` should be `$3/$2 * 100`), which will cause an `awk` syntax error.
- **Folder name mismatch:** the repo folder is `reeports/` and `config.sh` points to `./reports` — neither matches, and `monitor.sh` doesn't write to either one currently (it only prints to stdout).
- **No alerting logic yet** — thresholds are defined in `config.sh` but nothing compares usage against them or triggers a warning.
- A stray Vim swap file (`.monitor.sh.swp`) is included in the archive and can be safely deleted.

## Roadmap ideas

- Source `config.sh` from `monitor.sh` and use the threshold values to flag high CPU/memory/disk usage.
- Append output to `$LOG_FILE` instead of (or in addition to) printing to the terminal.
- Save timestamped reports into the reports directory.
- Add a cron-friendly mode for scheduled monitoring.
