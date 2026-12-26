# Valoria Radio 1.0.0

Released 2026-12-26 by Valoria Mods (BSC). Based on [GTA6 Custom Radio 2.0.4 by Kunaiss](https://github.com/kunaiss/GTA-6-Custom-Radio-Station/tree/675ccb37bba43479c34f3f4d57345eac7204a965). The upstream engine retains its original version number.

## Changes to the engine

- `src/decoders_impl.c` reduces the MP3 read buffer to 18,432 bytes to reduce the wait for live input.
- `src/radio_engine.cpp` uses WinHTTP and the built-in MP3 decoder for compatible direct streams, handles alternate stream endpoints, keeps FFmpeg fallback and avoids opening a duplicate waveOut device during in-game playback. Diagnostics report decoded samples.
- `src/real_station.cpp` reports when the game begins consuming audio.
- `src/youtube.cpp` adjusts FFmpeg probing for live streams and times out after 15 seconds without audio.

## Windows distribution

Added 12 station presets, four wheel graphics, local playback defaults and a bilingual installation guide. The installer checks for both game profiles, backs up replaced files and preserves personal playlists. The package excludes the launcher, game data, VISE, external media tools and music. See [BUILD.md](BUILD.md) for the corresponding source and tests.
