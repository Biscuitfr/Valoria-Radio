/* Single translation unit holding the implementations of the header-only decoders
 * that GTA6-FM ships in src/third_party (dr_mp3, dr_flac, dr_wav, stb_vorbis). */
/* Their files are opened so that Windows can still delete them while a song plays (share_open.h). */
#include "share_open.h"
#define _wfopen_s fm_wfopen_s

#define DR_MP3_IMPLEMENTATION
/* Keep the 16 KiB decoder minimum, but refill a live 128 kb/s radio
 * in ~130 ms chunks instead of 3 seconds of blocking reads. */
#define DRMP3_DATA_CHUNK_SIZE (16384 + 2048)
#include "../third_party/dr_mp3.h"

#define DR_FLAC_IMPLEMENTATION
#include "../third_party/dr_flac.h"

#define DR_WAV_IMPLEMENTATION
#include "../third_party/dr_wav.h"


// Modified by Valoria Mods (BSC) on 2026-12-26. See CHANGELOG.md for the audio changes.
