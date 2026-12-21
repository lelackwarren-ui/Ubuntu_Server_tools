# Commandes

| Commande | Description |
|---|---|
| `wdashboard` | Vue generale du serveur |
| `wcpu`, `wram`, `wdisk` | CPU, RAM et disques |
| `wnetwork` | Interfaces, routes et DNS |
| `wscan` | Cache local ARP/voisins (pas un scan actif) |
| `wports` | Ports TCP/UDP en ecoute |
| `wdns [nom]` | Resolution DNS |
| `waudit` | Audit local en lecture seule |
| `wssh` | Etat SSH et directives courantes |
| `wfirewall [status]` | Etat UFW |
| `wfirewall allow 22/tcp` | Ajouter une regle UFW avec confirmation |
| `wservices` | Lister les services |
| `wservices status ssh` | Etat d'un service |
| `wservices restart ssh` | Redemarrer un service avec confirmation |
| `wusers [list/current/show NOM]` | Informations sur les comptes |
| `wupdates [check/refresh/upgrade]` | Mises a jour APT |
| `wlogs [system/boot/errors/follow/service NOM]` | Journaux systeme |
| `wbackup SOURCE ARCHIVE.tar.gz` | Creer une archive de sauvegarde |
| `wstorage` | Vue des volumes et montages |
| `wlarge [DOSSIER] [TAILLE]` | Fichiers depassant 100M par defaut |

Les commandes qui modifient le systeme demandent une confirmation. Certaines commandes peuvent necessiter `sudo`.
