# Valoria Radio 1.0.0 • Guide français

## Installation

1. Ferme le jeu. Installe le pack Windows complet de [VISE 1.0.0](https://github.com/letilav0/VISE/releases/tag/v1.0.0) dans VODKA. Si tu utilises OpenSix, sauvegarde le chargeur puis utilise l’installateur de VISE pour le conserver. Garde les deux fichiers JSON du dossier `profiles` et le module `plugins\vise-textures.asi`.
2. Décompresse l’archive de Valoria Radio hors du jeu et du lanceur. Lance **Install.cmd** et sélectionne **vodka.exe**. L’installateur sauvegarde les fichiers remplacés et conserve tes playlists, ta musique et tes raccourcis.
3. En voiture, ouvre la roue et sélectionne **Skyrock** ou **NRJ**. Attends quelques secondes. Pour changer de station dans un groupe, utilise **Page suivante / Page précédente**, **X** sur Xbox ou **Carré** sur PlayStation.

| Groupe | Radios |
|---|---|
| France | Mouv', FIP, France Inter, franceinfo |
| Monde | Tipik (Belgique), 96.9 CKOI (Canada), KEXP (États-Unis), NTS 1 (Royaume-Uni), NPO 3FM (Pays-Bas), Deutschlandfunk Nova (Allemagne) |

**Custom** lit tes fichiers dans `plugins\gta6-custom-radio\music\`. Le dossier est vide à l’installation. Formats acceptés : MP3, FLAC, WAV, OGG, MP4, M4A, AAC et WMA. Aucun morceau ni aucune playlist personnelle ne sont fournis.

Les directs nécessitent Internet. Au premier démarrage, le moteur peut télécharger FFmpeg, yt-dlp et Deno. Pour gérer ces outils toi-même, désactive `youtube_auto_download` et `youtube_auto_update` en les mettant à 0 dans `radio.ini` avant le lancement. Place les trois exécutables dans `plugins\gta6-custom-radio\tools` pour profiter de l’AAC et du décodage de secours.

## Dépannage et restauration

- **Roue vide** — Vérifie que `vise.log` reconnaît le jeu 1.0.2.1 et charge `gta6-custom-radio.asi`. Utilise un seul exemplaire du module.
- **Silence** — Vérifie le volume Média du jeu et celui de la station. Essaie une autre radio, puis cherche `Valoria: feed` dans `plugins\gta6-custom-radio\radio.log`.
- **Doublon ou script bloqué** — Suis la [procédure manuelle](INSTALL.md). Sauvegarde le dossier du mod et son ASI avant toute fusion.
- **Retour en arrière** — Ferme le jeu et lance **Restore.cmd** avec le même vodka.exe. Conserve le dossier `Valoria-Radio-backup-1.0.0` créé à côté du lanceur. Tes musiques et playlists restent en place.

Version testée avec VODKA 0.9.0 sur Windows x64. La version 2.0.4 affichée dans le journal est celle du moteur de Kunaiss. [Code et crédits](https://github.com/Biscuitfr/Valoria-Radio/tree/v1.0.0).
