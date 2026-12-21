#!/usr/bin/env bash
# Couleurs partagees par les outils W-Tech.
if [[ -t 1 ]]; then
  W_RESET=$'\033[0m'; W_BOLD=$'\033[1m'
  W_RED=$'\033[31m'; W_GREEN=$'\033[32m'; W_YELLOW=$'\033[33m'
  W_BLUE=$'\033[34m'; W_CYAN=$'\033[36m'; W_MAGENTA=$'\033[35m'
else
  W_RESET= W_BOLD= W_RED= W_GREEN= W_YELLOW= W_BLUE= W_CYAN= W_MAGENTA=
fi
w_header() { printf "\n%b=== %s ===%b\n" "$W_BOLD$W_CYAN" "$*" "$W_RESET"; }
w_ok() { printf "%b[OK]%b %s\n" "$W_GREEN" "$W_RESET" "$*"; }
w_warn() { printf "%b[! ]%b %s\n" "$W_YELLOW" "$W_RESET" "$*"; }
w_error() { printf "%b[ERREUR]%b %s\n" "$W_RED" "$W_RESET" "$*" >&2; }
w_need_cmd() { command -v "$1" >/dev/null 2>&1 || { w_error "Commande requise absente : $1"; return 1; }; }
w_confirm() {
  local answer
  read -r -p "${1:-Confirmer ?} [y/N] " answer
  [[ "$answer" =~ ^([yY]|[yY][eE][sS]|[oO]|[oO][uU][iI])$ ]]
}
w_have_sudo() {
  if [[ $EUID -eq 0 ]]; then return 0; fi
  command -v sudo >/dev/null 2>&1 || { w_error "Cette action nécessite root ou sudo."; return 1; }
  sudo -v
}
