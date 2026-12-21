# Installation

## Prerequis
- Ubuntu Server avec Bash.
- `iproute2`, `systemd` et `coreutils` (generalement deja presents).
- `sudo` pour les fonctions d'administration.

## Installer
Depuis le dossier du projet :

```bash
chmod +x installer.sh uninstall.sh
./installer.sh
source ~/.bashrc
```

L'installation copie les scripts dans `~/.local/share/wtech-server-tools`, installe les commandes dans `~/.local/bin` et ajoute un bloc identifiable dans `~/.bashrc`.

Si `~/.local/bin` n'est pas dans le PATH, ouvrez une nouvelle session ou ajoutez-le manuellement.

## Desinstaller
```bash
./uninstall.sh
source ~/.bashrc
```

La desinstallation retire uniquement les fichiers W-Tech installes et son bloc `.bashrc`. Elle ne desinstalle aucun paquet systeme.
