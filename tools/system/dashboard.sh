#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT/config/colors.sh"
w_header "W-TECH | TABLEAU DE BORD"
printf "Hote       : %s\n" "$(hostname)"
printf "OS         : %s\n" "$(. /etc/os-release 2>/dev/null; echo "${PRETTY_NAME:-Inconnu}")"
printf "Kernel     : %s\n" "$(uname -r)"
printf "Uptime     : %s\n" "$(uptime -p 2>/dev/null || uptime)"
printf "Date       : %s\n" "$(date '+%Y-%m-%d %H:%M:%S %Z')"
printf "\nCPU        : "; (top -bn1 2>/dev/null | awk -F'[, ]+' '/Cpu\(s\)/ {print $2 "% utilise"; found=1} END{if(!found) print "voir wcpu"}')
printf "RAM        : "; free -h 2>/dev/null | awk '/^Mem:/ {printf "%s utilisees / %s (%s disponibles)\n",$3,$2,$7}'
printf "Disque /   : "; df -hP / 2>/dev/null | awk 'NR==2 {printf "%s utilise / %s (%s)\n",$3,$2,$5}'
printf "Adresses   : "; hostname -I 2>/dev/null || true
printf "\nServices en echec : "
if command -v systemctl >/dev/null 2>&1; then
  count=$(systemctl --failed --no-legend 2>/dev/null | wc -l)
  printf "%s\n" "$count"
else printf "systemd indisponible\n"; fi
