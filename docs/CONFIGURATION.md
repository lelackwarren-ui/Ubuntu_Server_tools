# Configuration

- Les couleurs et fonctions communes sont dans `config/colors.sh`.
- Les alias sont dans `config/aliases.sh`.
- Le prompt Git est dans `config/prompt.sh`.

## Prompt
Le prompt personnalise est active par defaut dans les shells interactifs. Pour le desactiver, ajoutez avant le bloc W-Tech dans `~/.bashrc` :

```bash
export WTECH_SERVER_PROMPT=0
```

## PATH
Les executables sont installes dans `~/.local/bin`. Verifiez avec :

```bash
printf '%s\\n' "$PATH"
```

## Dependances facultatives
`dig` (paquet `dnsutils`) enrichit les recherches DNS. `ufw` est requis pour l'outil pare-feu. `lsblk`, `findmnt`, `ss`, `ip` et `journalctl` sont fournis par les composants standards d'Ubuntu.
