#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "GESTION DES SERVICES SYSTEMD"
if [[ $# -eq 0 ]]; then systemctl list-units --type=service --all --no-pager; exit $?; fi
action="$1"; service="${2:-}"
case "$action" in
  status|start|stop|restart|reload|enable|disable)
    [[ -n "$service" ]] || { w_error "Usage: wservices $action NOM.service"; exit 2; }
    case "$action" in start|stop|restart|reload|enable|disable)
      w_warn "Action systemd : $action $service"
      w_confirm "Continuer ?" || exit 0
      sudo systemctl "$action" "$service" ;;
      *) systemctl status "$service" --no-pager ;;
    esac
    ;;
  failed) systemctl --failed --no-pager ;;
  *) echo "Usage: wservices [failed|status|start|stop|restart|reload|enable|disable] NOM.service"; exit 2 ;;
esac
