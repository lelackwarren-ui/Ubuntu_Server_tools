#!/usr/bin/env bash
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"; source "$ROOT/config/colors.sh"
dir="${1:-.}"; limit="${2:-100M}"
[[ -d "$dir" ]] || { w_error "Dossier introuvable : $dir"; exit 2; }
w_header "FICHIERS VOLUMINEUX : $dir (seuil $limit)"
find "$dir" -xdev -type f -size "+$limit" -printf '%s\t%p\n' 2>/dev/null | sort -nr | head -30 | while IFS=$'\t' read -r bytes path; do
  awk -v b="$bytes" 'BEGIN {printf "%8.2f MiB\t",b/1048576}'; printf "%s\n" "$path"
done
