#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$HOME/.local/share/wtech-server-tools"
BIN_DIR="$HOME/.local/bin"
BASHRC="$HOME/.bashrc"
MARK_START="# >>> W-TECH SERVER TOOLS >>>"
MARK_END="# <<< W-TECH SERVER TOOLS <<<"

[[ -d "$SCRIPT_DIR/tools" && -d "$SCRIPT_DIR/config" ]] || { echo "Structure du projet incomplete." >&2; exit 1; }
for f in config/colors.sh config/aliases.sh config/prompt.sh; do
  [[ -f "$SCRIPT_DIR/$f" ]] || { echo "Fichier manquant : $f" >&2; exit 1; }
done
mkdir -p "$INSTALL_DIR"/{config,tools/system,tools/network,tools/security,tools/administration,tools/storage} "$BIN_DIR"
cp -a "$SCRIPT_DIR/config/." "$INSTALL_DIR/config/"
cp -a "$SCRIPT_DIR/tools/." "$INSTALL_DIR/tools/"
chmod 644 "$INSTALL_DIR"/config/*.sh
find "$INSTALL_DIR/tools" -type f -name '*.sh' -exec chmod 755 {} \;

# Commandes publiques -> scripts internes.
declare -A COMMANDS=(
 [wdashboard]="system/dashboard.sh" [wcpu]="system/cpu.sh" [wram]="system/ram.sh" [wdisk]="system/disk.sh"
 [wnetwork]="network/network.sh" [wscan]="network/scanner.sh" [wports]="network/ports.sh" [wdns]="network/dns.sh"
 [waudit]="security/audit.sh" [wssh]="security/ssh.sh" [wfirewall]="security/firewall.sh"
 [wservices]="administration/services.sh" [wusers]="administration/users.sh" [wupdates]="administration/updates.sh" [wlogs]="administration/logs.sh"
 [wbackup]="storage/backup.sh" [wstorage]="storage/storage.sh" [wlarge]="storage/large-files.sh"
)
for cmd in "${!COMMANDS[@]}"; do
  cat > "$BIN_DIR/$cmd" <<EOF
#!/usr/bin/env bash
exec bash "$INSTALL_DIR/tools/${COMMANDS[$cmd]}" "\$@"
EOF
  chmod 755 "$BIN_DIR/$cmd"
done

# Ajouter PATH et chargement de configuration une seule fois.
touch "$BASHRC"
tmp="$(mktemp)"
awk -v start="$MARK_START" -v end="$MARK_END" '
  $0==start {skip=1; next}
  $0==end {skip=0; next}
  !skip {print}
' "$BASHRC" > "$tmp"
cat "$tmp" > "$BASHRC"; rm -f "$tmp"
cat >> "$BASHRC" <<EOF
$MARK_START
export PATH="\$HOME/.local/bin:\$PATH"
export WTECH_SERVER_HOME="$INSTALL_DIR"
[[ -f "\$WTECH_SERVER_HOME/config/aliases.sh" ]] && source "\$WTECH_SERVER_HOME/config/aliases.sh"
[[ -f "\$WTECH_SERVER_HOME/config/prompt.sh" ]] && source "\$WTECH_SERVER_HOME/config/prompt.sh"
$MARK_END
EOF
echo "Installation terminee."
echo "Rechargez le shell avec : source ~/.bashrc"
echo "Commandes : wdashboard, wnetwork, wservices, waudit, wbackup, etc."
