#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "MEMOIRE RAM ET SWAP"
if command -v free >/dev/null 2>&1; then free -h; else cat /proc/meminfo | head -12; fi
printf "\nPression memoire (si disponible) :\n"
for f in /proc/pressure/memory /proc/pressure/cpu /proc/pressure/io; do [[ -r "$f" ]] && { echo "$f"; cat "$f"; }; done
