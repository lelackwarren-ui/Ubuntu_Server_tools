#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
w_header "ESPACE DISQUE"
df -hT -x tmpfs -x devtmpfs
printf "\nInodes :\n"; df -i -x tmpfs -x devtmpfs
