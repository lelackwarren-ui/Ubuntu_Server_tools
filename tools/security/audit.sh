#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "AUDIT DE SECURITE (LECTURE SEULE)"
printf "Utilisateur courant : %s\n" "$(id)"
printf "Mises a jour : "
if command -v apt-get >/dev/null 2>&1; then
  apt list --upgradable 2>/dev/null | tail -n +2 | wc -l | xargs printf "%s paquet(s) en attente\n"
else echo "gestionnaire apt indisponible"; fi
printf "\nServices en echec :\n"; systemctl --failed --no-pager 2>/dev/null || true
printf "\nPorts en ecoute :\n"; ss -tuln 2>/dev/null || true
printf "\nPare-feu UFW :\n"; if command -v ufw >/dev/null 2>&1; then sudo ufw status verbose 2>/dev/null || ufw status verbose 2>/dev/null; else echo "UFW non installe"; fi
printf "\nDernieres connexions echouees (si journal accessible) :\n"
if command -v lastb >/dev/null 2>&1; then sudo lastb -n 5 2>/dev/null || echo "Acces root requis pour lastb."; fi
