#!/bin/bash
# Author: Kunal Pal
# Description: System Information Report Script (Question 2A)

echo "=========================================="
echo "Student: Kunal Pal | Roll No: 2601201042"
echo "Date: $(date)"
echo "=========================================="

echo -e "\n--- CPU Model & Cores ---"
echo "Model: $(sysctl -n machdep.cpu.brand_string)"
echo "Cores: $(sysctl -n hw.ncpu)"

echo -e "\n--- Memory Usage ---"
TOTAL_MEM=$(sysctl -n hw.memsize | awk '{printf "%.2f GB", $1/1024/1024/1024}')
echo "Total Memory: $TOTAL_MEM"
vm_stat | awk '/Pages active/ {print "Active Pages: " $3}'

echo -e "\n--- Top 3 Processes by CPU Usage ---"
ps aux | sort -nrk 3 | head -n 3 | awk '{print $11 " (CPU: " $3 "%)"}'

echo -e "\n=========================================="
echo "Report generated successfully."
