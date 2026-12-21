#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
if [[ $# -lt 2 ]]; then echo "Usage: wbackup SOURCE DESTINATION.tar.gz"; exit 2; fi
src="${1%/}"; dest="$2"
[[ -e "$src" ]] || { w_error "Source introuvable : $src"; exit 1; }
[[ "$src" != "/" ]] || { w_error "La sauvegarde de / entier n'est pas prise en charge par cet outil."; exit 2; }
mkdir -p "$(dirname -- "$dest")" || exit 1
w_header "SAUVEGARDE"
printf "Source      : %s\nDestination : %s\n" "$src" "$dest"
w_warn "Les fichiers verrouilles ou inaccessibles peuvent etre ignores."
w_confirm "Creer cette archive ?" || exit 0
tar -czf "$dest" -C "$(dirname -- "$src")" "$(basename -- "$src")"
status=$?
[[ $status -eq 0 ]] && w_ok "Archive creee : $dest" || w_error "Echec de la sauvegarde."
exit "$status"
