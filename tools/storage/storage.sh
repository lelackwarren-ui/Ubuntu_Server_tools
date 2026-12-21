#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "STOCKAGE ET SYSTEMES DE FICHIERS"
df -hT -x tmpfs -x devtmpfs
echo; echo "-- Points de montage --"; findmnt -rn -o SOURCE,TARGET,FSTYPE,OPTIONS 2>/dev/null | head -40
if command -v lsblk >/dev/null 2>&1; then echo; echo "-- Peripheriques --"; lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS; fi
