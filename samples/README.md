# Sample .SAX songs

Three songs in the [.SAX format](../docs/SAX-FORMAT.md), for anyone adding .SAX support to a player, tracker or converter. Each one exercises different parts of the format.

| File | Parts | What it shows |
| --- | --- | --- |
| [SIDAMPANTHEM.SAX](SIDAMPANTHEM.SAX) | 2 (stereo) | Every common section: full tags, song length (LN) and music end (ME), lyrics (WD), and a Koala picture (PI) with the album-art crop set to middle. |
| [JOHNNYBGOODE.SAX](JOHNNYBGOODE.SAX) | 2 (stereo) | A classic 6-voice Sidplayer arrangement with synced lyrics and tags. Arranged by Jerry Roth (DrJ5). |
| [ROLLCALL8.SAX](ROLLCALL8.SAX) | 8 | A test song for 8 SIDs: one part per SID, plus an MX section placing the parts (1 left, 2 right, 3-4 center, 5 left, 6 right, 7-8 default). |

## Quick facts

- Each file starts with `SAX`, a format version, a minimum reader version and the header size, then typed sections: a 2-letter type, a 2-byte little-endian length, and the value. `EN` ends the file.
- Each music part (`PT`) is the original .MUS / .STR / .SA3-.SA8 file byte for byte, after a 1-byte part number, so extracting gives the exact Sidplayer files.
- `LN` and `ME` are in player ticks, 60 a second on PAL and NTSC.
- A reader skips any section it doesn't know.

## Credits

- **SIDAMPANTHEM.SAX:** SIDAmp Anthem by Chris Kewl. Cover art: DJ Wags by Chris Kewl.
- **JOHNNYBGOODE.SAX:** "Johnny B. Goode" by Chuck Berry; Sidplayer arrangement by Jerry Roth (DrJ5); lyrics synced by Chris Kewl. Included as a tribute.
- **ROLLCALL8.SAX:** a test song written for SIDAmp.
