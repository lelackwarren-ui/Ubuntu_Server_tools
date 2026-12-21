#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "PARE-FEU UFW"
command -v ufw >/dev/null 2>&1 || { w_error "UFW n'est pas installe."; exit 1; }
if [[ "${1:-}" == "status" || $# -eq 0 ]]; then sudo ufw status verbose; exit $?; fi
case "$1" in
  enable|disable|reload)
    w_warn "Cette action modifie le pare-feu et peut couper une session distante."
    w_confirm "Executer sudo ufw $1 ?" || exit 0
    sudo ufw "$1"
    ;;
  allow|deny|delete)
    [[ $# -ge 2 ]] || { w_error "Usage: wfirewall $1 <port|regle>"; exit 2; }
    w_warn "Regle UFW a modifier : $*"
    w_confirm "Executer sudo ufw $* ?" || exit 0
    sudo ufw "$@"
    ;;
  *) echo "Usage: wfirewall [status|enable|disable|reload|allow PORT|deny PORT|delete REGLE]"; exit 2 ;;
esac
