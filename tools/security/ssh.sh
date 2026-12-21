#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "ETAT ET CONFIGURATION SSH"
if command -v systemctl >/dev/null 2>&1; then
  systemctl status ssh --no-pager 2>/dev/null || systemctl status sshd --no-pager 2>/dev/null || true
fi
cfg=/etc/ssh/sshd_config
if [[ -r "$cfg" ]]; then
  echo; echo "-- Directives explicites (les valeurs effectives peuvent venir de fichiers inclus) --"
  grep -E '^[[:space:]]*(Port|PermitRootLogin|PasswordAuthentication|PubkeyAuthentication|AllowUsers|AllowGroups)[[:space:]]' "$cfg" || true
  echo; echo "Verifier la configuration avec : sudo sshd -t"
else w_warn "$cfg introuvable ou inaccessible"; fi
