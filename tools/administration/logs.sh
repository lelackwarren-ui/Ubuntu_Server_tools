#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "JOURNAUX SYSTEME"
case "${1:-system}" in
  system) journalctl -n "${2:-50}" --no-pager ;;
  boot) journalctl -b -n "${2:-50}" --no-pager ;;
  service) [[ -n "${2:-}" ]] || { echo "Usage: wlogs service NOM.service [N]"; exit 2; }; journalctl -u "$2" -n "${3:-50}" --no-pager ;;
  errors) journalctl -p err -n "${2:-50}" --no-pager ;;
  follow) journalctl -f ;;
  *) echo "Usage: wlogs [system|boot|errors|follow|service NOM.service] [N]" ;;
esac
