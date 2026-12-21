#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
host="${1:-}"
if [[ -z "$host" ]]; then read -r -p "Nom de domaine ou IP : " host; fi
[[ -n "$host" ]] || { w_error "Aucune cible fournie."; exit 2; }
w_header "RECHERCHE DNS : $host"
if command -v dig >/dev/null 2>&1; then dig "$host" +noall +answer
elif command -v getent >/dev/null 2>&1; then getent ahosts "$host"
else w_error "Installez dnsutils (dig) ou utilisez getent."; exit 1; fi
