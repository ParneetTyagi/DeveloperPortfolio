#!/usr/bin/env bash
# Author: Parneet Tyagi (Roll No: 2601730105)
# Description: Prints system report with header, CPU, memory, and top 3 CPU processes.

echo "============================================================"
echo "Name: Parneet Tyagi | Roll No: 2601730105 | Date: $(date)"
echo "============================================================"

if command -v lscpu >/dev/null 2>&1; then
    echo "CPU Info:"
    lscpu | grep -E "Architecture|Model name|CPU\(s\):" || true
else
    echo "CPU: $(sysctl -n machdep.cpu.brand_string 2>/dev/null || uname -m) | Cores: $(sysctl -n hw.ncpu 2>/dev/null || nproc)"
fi

echo ""
echo "Memory:"
if command -v free >/dev/null 2>&1; then
    free -h | awk 'NR==1 || /^Mem:/ {print $0}'
else
    TOTAL_BYTES=$(sysctl -n hw.memsize)
    TOTAL_GB=$(awk -v b="$TOTAL_BYTES" 'BEGIN {printf "%.1fG", b/1073741824}')
    echo "Total Memory: ${TOTAL_GB}"
    vm_stat | awk '
        /Pages active/ {active=$3}
        /Pages wired down/ {wired=$4}
        /Pages occupied by compressor/ {comp=$5}
        END {
            gsub(/\./, "", active); gsub(/\./, "", wired); gsub(/\./, "", comp);
            used_gb = ((active + wired + comp) * 16384) / 1073741824;
            printf "Approx Used Memory: %.1fG\n", used_gb;
        }
    '
fi

echo ""
echo "Top 3 Processes by CPU Usage:"
if ps -eo pid,comm,%cpu,%mem --sort=-%cpu >/dev/null 2>&1; then
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 4
else
    ps -Ao pid,comm,%cpu,%mem -r | head -n 4
fi

echo "============================================================"
echo "Report generated successfully."
