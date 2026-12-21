#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "PORTS EN ECOUTE"
if command -v ss >/dev/null 2>&1; then
  ss -tulpen
else
  w_error "La commande ss est absente (paquet iproute2)."; exit 1
fi
