# 📻 Valoria Radio

**Your music. Your radio. Your Vice City.**

[**Download v1.0.0 for Windows x64**](https://github.com/Biscuitfr/Valoria-Radio/releases/download/v1.0.0/Valoria-Radio-v1.0.0-Windows-x64.zip) · [Guide en français](package/LISEZ-MOI.md) · [Release notes](https://github.com/Biscuitfr/Valoria-Radio/releases/tag/v1.0.0)

Valoria Radio adds **12 live stations from 7 countries** to the GTA VI radio wheel. Select Skyrock or NRJ directly, browse the France and Monde groups, or play your own files on Custom. Developed by **Valoria Mods** with permission from **Kunaiss**, based on [GTA6 Custom Radio 2.0.4](https://github.com/kunaiss/GTA-6-Custom-Radio-Station/tree/675ccb37bba43479c34f3f4d57345eac7204a965).

<p align="center">
  <img src="package/plugins/gta6-custom-radio/stations/01-Skyrock/logo.png" width="104" alt="Skyrock">
  <img src="package/plugins/gta6-custom-radio/stations/02-NRJ/logo.png" width="104" alt="NRJ">
  <img src="package/plugins/gta6-custom-radio/stations/03-France/logo.png" width="104" alt="France">
  <img src="package/plugins/gta6-custom-radio/stations/04-Monde/logo.png" width="104" alt="Monde">
</p>

| Wheel entry | What you hear |
|---|---|
| Skyrock | French rap and hip-hop |
| NRJ | Hit music from France |
| France | Mouv', FIP, France Inter, franceinfo |
| Monde | Tipik (BE), 96.9 CKOI (CA), KEXP (US), NTS 1 (GB), NPO 3FM (NL), Deutschlandfunk Nova (DE) |
| Custom | Your own local music. This entry is silent until you add files. |

## Install

Tested on **Windows x64**, **GTA VI 1.0.2.1**, **VODKA 0.9.0** and **VISE 1.0.0** in single-player. Live stations need internet access. Station availability can vary by region.

1. Close the game. Install the complete [VISE Windows Runner Bundle](https://github.com/letilav0/VISE/releases/tag/v1.0.0) in your VODKA folder, including the two JSON files in `profiles` and `plugins\vise-textures.asi`. If you use OpenSix, back up your loader first and use VISE's installer to preserve it.
2. Extract **Valoria-Radio-v1.0.0-Windows-x64.zip** outside the game and launcher directories. Keep the extracted folder for rollback.
3. Run **Install.cmd** and select **vodka.exe** in the launcher folder you actually use. The installer checks the prerequisites and backs up replaced files. It does not install VISE or replace your loader.
4. Launch the game and open the radio wheel in a vehicle. Select **Skyrock** or **NRJ** and allow a few seconds for the stream to start.

With the wheel open on **France** or **Monde**, use **Page Down / Page Up** to change stations. **X** on Xbox or **Square** on PlayStation selects the next station. Existing custom bindings take priority.

### Your music and privacy

Put your own MP3, FLAC, WAV, OGG, MP4, M4A, AAC or WMA files in `plugins\gta6-custom-radio\music\`. The package contains no songs or personal playlists. Enabled playlist sources get separate entries.

Direct MP3 stations use the built-in decoder when supported. AAC and fallback decoding use FFmpeg. The upstream plugin can automatically download FFmpeg, yt-dlp and Deno on first run, even without a YouTube playlist. To manage these tools yourself, place the three executables in `plugins\gta6-custom-radio\tools\` and set `youtube_auto_download=0` and `youtube_auto_update=0` in `radio.ini` before launch.

### Existing installations and rollback

Valoria uses the same `gta6-custom-radio.asi` filename as the original mod. **Run one copy only**. Existing music, playlists and key bindings stay in place. The installer sets `mode=wheel`, `game_sound=1`, `separate_stations=1` and `show_custom=1`. To undo the installation, close the game, run **Restore.cmd** and select the same executable. Keep `Valoria-Radio-backup-1.0.0` beside the launcher. New music, fonts, caches and user files remain in place.

If the installer reports a duplicate station or Windows blocks the unsigned script, follow the [manual installation guide](package/INSTALL.md). Never overwrite existing station folders without a backup.

### Troubleshooting

- **No new entries** — Check `vise.log` for `matched target image` and `loaded plugin 'gta6-custom-radio.asi'`. If it reports no known builds, reinstall the VISE profiles.
- **No sound** — Check the game's Media slider and the station volume. Try a second station. In `plugins\gta6-custom-radio\radio.log`, look for `Valoria: feed` and `game reader advancing`.
- **Version shown as 2.0.4** — This is the engine version. The Valoria release is 1.0.0. See `SOURCE.txt`.

## Development

[Build and test](BUILD.md) · [Changes from upstream](CHANGELOG.md) · [Settings reference](docs/SETTINGS.md)

Valoria Radio is distributed under [GPL-3.0-or-later](LICENSE). See [upstream credits](docs/UPSTREAM.md#credits) for GTA6-FM by mastersword64, VISE by letilav0 and the original contributors. Third-party components retain their licenses.

## 🗺️ Roadmap

### Audio System

- [x] Local music playback testing.
- [x] MP3 decoding tests.
- [x] AAC decoding tests.
- [x] Audio buffering improvements.
- [x] Verify live playback in game on VODKA.
- [ ] Verify all stations across regions and additional runner versions.

### Future Improvements

- [ ] Expanded radio station selection.
- [ ] Custom radio station URLs.
- [ ] Favorite radio stations.
- [ ] Improved station switching.
- [x] Valoria wheel icons.
- [ ] Track and artist information.
- [ ] Automatic reconnection.
- [ ] Improved audio performance.
- [ ] Additional customization options.

The roadmap is subject to change depending on technical limitations and community feedback.

## 🐛 Bug Reports & Suggestions

Found a bug or have an idea for a new feature?

You can help improve Valoria Radio by reporting issues through GitHub or joining our official Discord server.

When reporting an issue, please include:

- Your game version.
- Your VODKA version.
- Your Valoria Radio version.
- A detailed description of the issue.
- Relevant log excerpts. Remove personal paths, playlist links and tokens before posting.

## ❤️ Support Valoria Mods

Valoria Mods is an independent community-driven project dedicated to improving the GTA VI experience.

You can support our development by:

- Starring this repository.
- Sharing our projects.
- Reporting bugs.
- Providing constructive feedback.
- Joining our Discord community.
- Supporting us through voluntary donations.

Every contribution helps us improve our projects and develop new content.

## 👥 Credits

| Contributor | Role |
|---|---|
| **Kunaiss** | Original mod creator |
| **BSC** | Valoria Radio development and maintenance |
| **Valoria Mods** | Project development and community support |

Special thanks to **Kunaiss** for granting permission to continue developing and publicly release this adapted version of his original mod.

Valoria Radio builds upon his original work. All respective credits and ownership remain with their original creators.

## 🌐 Official Links

- **Discord:** [Join our community](https://discord.gg/JAhaAT8bnj)
- **GitHub:** [Valoria Mods](https://github.com/Biscuitfr)
- **YouTube:** [Valoria](https://www.youtube.com/@valoria_fr)
- **X / Twitter:** [Follow our development](https://x.com/TomRico5)
- **GTA6-Mods:** [Official profile](https://gta6-mods.fr/en/profile/bsc/)

## ⚖️ License & Disclaimer

Valoria Radio is an independent, unofficial modification.

This project is not affiliated with, endorsed by or sponsored by Rockstar Games or Take-Two Interactive.

All game assets, trademarks, radio stations, music and third-party content belong to their respective owners.

Valoria Radio does not claim ownership of any third-party audio content. Users are responsible for complying with applicable copyright laws and streaming service terms.

The original mod creator's permission and applicable third-party licenses must be respected. Redistribution and modification rights are subject to the applicable licenses.

Use this modification at your own risk.

---

**Developed with passion by Valoria Mods.**

*Your music. Your radio. Your Vice City.*

⭐ If you enjoy our work, consider starring this repository!
