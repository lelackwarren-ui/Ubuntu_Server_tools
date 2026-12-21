#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "COMPTES UTILISATEURS"
case "${1:-list}" in
  list) getent passwd | awk -F: '$3 >= 1000 && $3 < 60000 {printf "%-20s UID=%-7s HOME=%s\n",$1,$3,$6}' ;;
  current) id; groups ;;
  show) [[ -n "${2:-}" ]] || { echo "Usage: wusers show UTILISATEUR"; exit 2; }; id "$2" ;;
  *) echo "Usage: wusers [list|current|show UTILISATEUR]"; exit 2 ;;
esac
