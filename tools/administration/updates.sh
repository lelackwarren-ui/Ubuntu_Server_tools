#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "MISES A JOUR APT"
command -v apt >/dev/null 2>&1 || { w_error "APT indisponible."; exit 1; }
case "${1:-check}" in
  check) apt list --upgradable 2>/dev/null ;;
  refresh)
    w_warn "La liste des paquets va etre actualisee."
    w_confirm "Executer sudo apt update ?" && sudo apt update ;;
  upgrade)
    w_warn "Les paquets du systeme vont etre mis a niveau."
    w_confirm "Executer sudo apt upgrade ?" && sudo apt upgrade ;;
  *) echo "Usage: wupdates [check|refresh|upgrade]"; exit 2 ;;
esac
