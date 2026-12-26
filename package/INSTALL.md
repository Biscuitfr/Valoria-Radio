# Valoria Radio 1.0.0 • Windows x64

Close GTA VI. Install [VISE 1.0.0](https://github.com/letilav0/VISE/releases/tag/v1.0.0) using its Windows Runner Bundle for VODKA. The game version tested is 1.0.2.1. Use the launcher folder with vodka.exe, vise_core.dll, xinput1_4.dll, profiles/1.0.2.1.json, profiles/natives.1.0.2.1.json and plugins/vise-textures.asi.

Extract this archive outside the launcher. Run **Install.cmd**, select **vodka.exe**, then launch the game. With the radio wheel open, choose Skyrock or NRJ directly. On France or Monde use PgDn / PgUp, Xbox X or PlayStation Square. Allow a few seconds for buffering. Add your own files to plugins/gta6-custom-radio/music to hear Custom.

On first use the upstream engine can download FFmpeg, yt-dlp and Deno. To opt out before launch, set youtube_auto_download=0 and youtube_auto_update=0 in radio.ini. Supply those tools in the tools folder yourself for AAC and fallback playback. Live radio uses the network. The package includes no music.

## Rollback

Close the game. Run **Restore.cmd** from the same package and select vodka.exe. Keep the backup folder next to the executable. Restore archives the four installed station folders and restores the previous plugin and replaced configuration files. Personal music and playlists remain in place.

## Manual installation and merging

1. Back up the entire existing plugins/gta6-custom-radio folder and its ASI outside plugins. Keep your backup for manual restoration.
2. For a fresh install, copy the contents of the package's plugins folder into VODKA/plugins. For an existing install, replace only gta6-custom-radio.asi and SOURCE.txt, then add missing fonts from the package.
3. In the existing radio.ini, set mode=wheel, game_sound=1, separate_stations=1 and show_custom=1. Keep your personal youtube.txt and music folder.
4. Merge streams.txt by URL, keeping one entry per address. Add the four supplied station folders under stations. If a folder already has that source=stream:URL, keep one copy, preserve its permanent id and settings, and move it into the matching group if desired. Keep only one ASI.
5. Restart the game. Restore manually by moving your changed ASI and data folder out of plugins and putting the backup in their place.

[Full documentation and source](https://github.com/Biscuitfr/Valoria-Radio/tree/v1.0.0) · [Report a problem](https://github.com/Biscuitfr/Valoria-Radio/issues)
