#!/bin/bash
# Mini Project 02: Log Analyzer
# Demonstrates grep, sort, uniq, and wc on a log file.
# Usage: ./05-log-analyzer.sh <log_file>

log_file="$1"

if [ -z "$log_file" ]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

if [ ! -f "$log_file" ]; then
    echo "Error: File '$log_file' not found."
    exit 1
fi

echo "=== Log Summary: $log_file ==="
echo "Total lines: $(wc -l < "$log_file")"
echo "Total errors (case-insensitive): $(grep -ci "error" "$log_file")"
echo "Total warnings (case-insensitive): $(grep -ci "warn" "$log_file")"

echo ""
echo "=== Top Repeated Error Messages ==="
grep -i "error" "$log_file" | sort | uniq -c | sort -rn | head -n 5
