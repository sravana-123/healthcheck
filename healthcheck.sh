#!/bin/bash

LOG_FILE="healthlog.txt"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

{
  echo "============================================"
  echo "System Health Check Report — $TIMESTAMP"
  echo "============================================"
  echo

  # Date & Time
  echo "Date & Time: $TIMESTAMP"
  echo

  # System Info
  echo "System Info:"
  uname -a
  echo

  # Uptime
  echo "System Uptime:"
  if command -v systeminfo >/dev/null 2>&1; then
    systeminfo | grep "System Boot Time"
  else
    echo "Uptime info not available"
  fi
  echo

  # CPU Load
  echo "CPU Load (simulated for Windows):"
  if command -v wmic >/dev/null 2>&1; then
    wmic cpu get loadpercentage
  else
    echo "CPU load info not available"
  fi
  echo

  # Memory Usage
  echo "Memory Usage (in MB):"
  if command -v wmic >/dev/null 2>&1; then
    wmic OS get FreePhysicalMemory,TotalVisibleMemorySize /Value
  else
    echo "Memory info not available"
  fi
  echo

  # Disk Usage
  echo "Disk Usage:"
  if command -v df >/dev/null 2>&1; then
    df -h
  else
    wmic logicaldisk get size,freespace,caption
  fi
  echo

  # Top 5 Memory-consuming processes
  echo "Top 5 Memory-Consuming Processes:"
  if command -v tasklist >/dev/null 2>&1; then
    tasklist | sort /R /+66 | head -n 6
  else
    echo "Process info not available"
  fi
  echo

  # Service Status
  echo "Service Status Check (nginx, ssh):"
  for service in nginx ssh; do
    if command -v sc >/dev/null 2>&1; then
      sc query "$service" | grep "RUNNING" >/dev/null && echo "$service: Running" || echo "$service: Not Running"
    else
      echo "$service: Cannot check service"
    fi
  done
  echo

  echo "Health check completed at: $TIMESTAMP"
  echo "============================================"
} >> "$LOG_FILE"
