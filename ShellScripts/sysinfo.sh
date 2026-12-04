
#!/bin/bash

# Author: Kamal
# Roll No: 2601730315
# Script: System Information Report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Kamal"
echo "Roll No: 2601730315"
echo "Date: $(date)"
echo ""

echo "---------- CPU INFORMATION ----------"
grep -m 1 "model name" /proc/cpuinfo
echo "Number of Cores: $(nproc)"

echo ""
echo "---------- MEMORY INFORMATION ----------"
free -h | awk 'NR==2 {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "---------- TOP 3 PROCESSES BY CPU ----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
