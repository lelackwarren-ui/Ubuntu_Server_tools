#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "INFORMATIONS RESEAU"
echo "-- Interfaces et adresses --"; ip -brief address 2>/dev/null || ifconfig 2>/dev/null || true
echo; echo "-- Routes --"; ip route 2>/dev/null || route -n 2>/dev/null || true
echo; echo "-- DNS --"; if [[ -r /etc/resolv.conf ]]; then grep -E '^(nameserver|search|domain)' /etc/resolv.conf || true; fi
echo; echo "-- Nom de machine --"; hostname -f 2>/dev/null || hostname
