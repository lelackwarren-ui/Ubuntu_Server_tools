#!/usr/bin/env bash
set -Eeuo pipefail
INSTALL_DIR="$HOME/.local/share/wtech-server-tools"
BIN_DIR="$HOME/.local/bin"
BASHRC="$HOME/.bashrc"
MARK_START="# >>> W-TECH SERVER TOOLS >>>"
MARK_END="# <<< W-TECH SERVER TOOLS <<<"
if [[ -f "$BASHRC" ]]; then
  tmp="$(mktemp)"
  awk -v start="$MARK_START" -v end="$MARK_END" '
    $0==start {skip=1; next}
    $0==end {skip=0; next}
    !skip {print}
  ' "$BASHRC" > "$tmp"
  cat "$tmp" > "$BASHRC"; rm -f "$tmp"
fi
commands=(wdashboard wcpu wram wdisk wnetwork wscan wports wdns waudit wssh wfirewall wservices wusers wupdates wlogs wbackup wstorage wlarge)
for cmd in "${commands[@]}"; do rm -f "$BIN_DIR/$cmd"; done
rm -rf "$INSTALL_DIR"
echo "W-Tech Server Tools desinstalle."
echo "Le dossier de sauvegarde personnel et les paquets systeme ne sont pas modifies."
echo "Rechargez le shell avec : source ~/.bashrc"
