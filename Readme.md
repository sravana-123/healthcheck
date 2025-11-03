# System Health Check Script

## Project Overview
This project contains a Bash script named `healthcheck.sh` that performs a system health check and logs the results to `healthlog.txt`.  
It works on **Windows using Git Bash** and collects key system information, including CPU, memory, disk usage, uptime, running services, and top memory-consuming processes.

---

## Features
- Shows current system date and time
- Displays system uptime
- Shows CPU load
- Shows memory usage
- Shows disk usage
- Lists top 5 memory-consuming processes
- Checks if services like nginx and ssh are running
- Logs all output to `healthlog.txt` with a timestamp

---

## Requirements
- Windows OS  
- Git Bash  
- Utilities: `wmic`, `tasklist`, `systeminfo`, `sc` (all available in Windows by default)

> Note: Linux users will need to adjust the script to use Linux-native commands like `uptime`, `free`, and `ps`.

---

## Setup and Usage

1. Open VS Code and open the folder containing `healthcheck.sh`.  
2. Open the terminal in VS Code (**Ctrl + `**).  
3. Make the script executable:
   ```bash
   chmod +x healthcheck.sh
