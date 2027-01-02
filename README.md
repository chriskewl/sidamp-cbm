# SIDAmp 64

A stereo player for Commodore 64 CGSC songs (Compute!'s Sidplayer `.MUS`, `.STR` and `.WDS` lyrics, and
single-file `.SAX` songs), by Chris Kewl. Plays the `.MUS` on SID 1 and its `.STR` partner on a second SID, with
lyrics, folders, favorites, play modes, an REU cache and a screen saver, plus SIDAmp Studio for editing titles,
lyrics and lyric timing. Info and updates: [chriskewl.com](https://chriskewl.com).

## Download

The current build is **[SIDAmp v1.0 R2](https://github.com/chriskewl/sidamp-cbm/releases/tag/v1.0R2)**, the third
release candidate for 1.0: disk images (`.d64`, `.d71`, `.d81`) and zips for SD2IEC, Pi1541 and the Ultimate's
SoftIEC. Start with the tester notes (PDF) on the release page.

SIDAmp uses its own clean-room music engine: written from the published file format and black-box listening
tests, not from the original Compute! code. Its output was checked frame by frame against the original engine.

## Requirements

- A Commodore 64 (or a C128 in 64 mode), C64 Ultimate / Ultimate 64, or an emulator such as VICE.
- A second SID for stereo songs (any address $D420-$D7E0 or $DE00-$DFE0; $DF00-$DFE0 only without an REU).
  Without one, stereo songs play in mono on SID 1.
- Optional: an REU (caches songs for instant replays, and plays songs over 12K), JiffyDOS, a turbo CPU.

## Using it

```
LOAD"SIDAMP",8
RUN
```

Put your `.MUS`/`.STR`/`.WDS` or `.SAX` files on the same disk or in folders (or choose another drive in
Config). Press F7 on the playlist, or H on the other screens, for help, or read the [manual](docs/MANUAL.md). Songs up to 12K play on any C64;
bigger `.MUS`/`.STR` songs play with an REU, up to 32K a part.

## Building

The source code is published with the 1.0 release. It builds with Python 3 (`py65`, `Pillow`, `segno`) and a
single script; details will be here then.

## Documentation

| File | What |
|---|---|
| [docs/MANUAL.md](docs/MANUAL.md) | how to use SIDAmp: keys, screens, settings, files |
| [CHANGELOG.md](CHANGELOG.md) | what changed in each version |
| [docs/MUS_SPEC.md](docs/MUS_SPEC.md) | the `.MUS` format and engine behavior, as found while writing the clean-room engine |
| [docs/SAX-FORMAT.md](docs/SAX-FORMAT.md) | the `.SAX` single-file song format (draft): music parts, lyrics, tags, timing, pictures |
| [samples/](samples/) | sample `.SAX` songs for testing readers and writers |
| [docs/IDEAS.md](docs/IDEAS.md) | ideas for later versions |

Enjoying this? It's free, and it always will be. If you'd like to
say thanks, you can buy me a cold brew: https://ko-fi.com/chriskewl

## License

GPL-3.0-or-later. See [LICENSE](LICENSE). Songs are not part of this repository.
