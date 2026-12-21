#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "APPAREILS DEJA OBSERVES SUR LE RESEAU"
echo "Affiche le cache ARP/voisinage local ; ce n'est pas un scan actif."
ip neigh show 2>/dev/null || { w_warn "iproute2 indisponible"; exit 1; }
if command -v arp >/dev/null 2>&1; then echo; arp -an; fi
echo
w_warn "Pour decouvrir d'autres appareils, utilisez uniquement un reseau que vous administrez."
