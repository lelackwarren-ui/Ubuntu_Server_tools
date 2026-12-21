#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "PROCESSEUR"
printf "Architecture : %s\n" "$(uname -m)"
printf "CPU          : %s\n" "$(awk -F: '/model name/ {sub(/^[ \t]+/,"",$2); print $2; exit}' /proc/cpuinfo 2>/dev/null)"
printf "Coeurs log.  : %s\n" "$(nproc 2>/dev/null || grep -c '^processor' /proc/cpuinfo)"
printf "Charge       : %s\n" "$(cut -d' ' -f1-3 /proc/loadavg 2>/dev/null)"
if command -v top >/dev/null 2>&1; then top -bn1 | sed -n '1,5p'; fi
