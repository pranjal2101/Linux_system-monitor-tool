#!/bin/bash

# System Monitoring & Auto-Report Script
# Author:Pranjal Agarwal

# 1) Create a timestamp and report file name
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
REPORT_FILE="system_report_$TIMESTAMP.txt"

echo "System Report - Genrated at $TIMESTAMP" > "$REPORT_FILE"
echo "========================================" >> "REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "=== SYSTEM IMFORMATION ===" >> "$REPORT_FILE"
echo "Hostname: $(hostname)" >> "$REPORT_FILE"
echo "Operationg System: $(uname -o)" >> "$REPORT_FILE"
echo "Kernel: $(uname -r)" >> "$REPORT_FILE"
echo "Uptime: $(uptime -p)" >> "$REPORT_FILE"
echo "Logged-in User: $(whoami)" >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "=== CPU & MEMORY STATUS ===" >> "$REPORT_FILE"

# Memory usage
echo "" >> "$REPORT_FILE"
echo "--- Memory Usage ---" >> "$REPORT_FILE"
free -h >> "$REPORT_FILE"

# Top 5 processes by CPU usage
echo "" >> "$REPORT_FILE"
echo "--- Top 5 CPU-consuming Processes ---" >> "$REPORT_FILE"
ps aux --sort=-%cpu | head -6 >> "$REPORT_FILE"

# Top 5 processes by Memory usage
echo "" >> "$REPORT_FILE"
echo "--- Top 5 Memory-consuming Processes ---" >> "$REPORT_FILE"
ps aux --sort=-%mem | head -6 >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "=== DISK & STORAGE STATUS ===" >> "$REPORT_FILE"

# Disk space usage
echo "" >> "$REPORT_FILE"
echo "--- Disk Usage (df -h) ---" >> "$REPORT_FILE"
df -h >> "$REPORT_FILE"

# Top level directory sizes in home folder
echo "" >> "$REPORT_FILE"
echo "--- Directory Sizes in Home (~) ---" >> "$REPORT_FILE"
du -sh ~/* 2>/dev/null >> "$REPORT_FILE"

# Top 5 largest directories
echo "" >> "$REPORT_FILE"
echo "--- Top 5 Largest Directories ---" >> "$REPORT_FILE"
du -sh ~/* 2>/dev/null | sort -hr | head -5 >> "$REPORT_FILE"


echo "" >> "$REPORT_FILE"
echo "=== NETWORK STATUS ===" >> "$REPORT_FILE"

# Show local IP
echo "" >> "$REPORT_FILE"
echo "--- Local IP Address ---" >> "$REPORT_FILE"
hostname -I >> "$REPORT_FILE"

# Ping test to check internet connection
echo "" >> "$REPORT_FILE"
echo "--- Internet Connectivity Test (Ping Google) ---" >> "$REPORT_FILE"
ping -c 3 google.com >> "$REPORT_FILE" 2>/dev/null

# DNS resolution
echo "" >> "$REPORT_FILE"
echo "--- DNS Lookup for google.com ---" >> "$REPORT_FILE"
nslookup google.com >> "$REPORT_FILE" 2>/dev/null

# Show default route
echo "" >> "$REPORT_FILE"
echo "--- Default Network Route ---" >> "$REPORT_FILE"
ip route show >> "$REPORT_FILE"

# Active listening ports
echo "" >> "$REPORT_FILE"
echo "--- Active Listening Ports ---" >> "$REPORT_FILE"
ss -tuln >> "$REPORT_FILE"


echo "" >> "$REPORT_FILE"
echo "=== END OF REPORT ===" >> "$REPORT_FILE"
echo "Report generated on: $(date)" >> "$REPORT_FILE"

echo ""
echo "📌 System Report generated successfully!"
echo "📄 File saved as: $REPORT_FILE"














