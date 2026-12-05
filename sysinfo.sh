#!/bin/bash
# Author: Kunal Yadav (Roll No. 2601420002)
# Description: Prints a formatted system information report.

NAME="Kunal Yadav"
ROLL="2601420002"

echo "=============================================="
echo " System Report | $NAME | Roll No: $ROLL"
echo " Date: $(date)"
echo "=============================================="

echo
echo "--- CPU ---"
echo "Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "Cores: $(nproc)"

echo
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "\nUsed:  " $3}'

echo
echo "--- Top 3 Processes by CPU ---"
ps aux --sort=-%cpu | head -4 | awk '{printf "%-12s %-8s %-6s %s\n", $1, $2, $3, $11}'

echo
echo "=============================================="
echo " Report generated successfully."
echo "=============================================="
