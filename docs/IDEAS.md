# SIDAmp ideas and postponed items

Things we cut, postponed or might do later. Not a promise; revisit after 1.0.

## Hardware
- SuperCPU + SuperRAM support (65816, 24-bit RAM above 64 KB): song cache and big songs, like the REU.
  Needs a separate 65816 code path and a tester with the hardware; VICE xscpu64 for emulation.
- GeoRAM support: same jobs as the REU, works on a plain 6502.

## Features cut or postponed
- SEARCH SONG DURATIONS (removed in 0.98 for memory).
- `*` line on the Lyrics & Info help page (no room in 0.98).
- Removing a favorite in the favorites view could dim the row instead of closing the gap.
- Missing-SID2 check (left out on purpose).

## Editions (roadmap)
- 1.1 cartridge + companion disk; 1.2 IEC / folder edition with full-path favorites;
  1.3 standalone C64U edition (ZIP); 1.4 SIDAmp 128.

## 0.99 / 1.0 UI follow-ups
- Mono songs: light both speakers in sync when the song is mirrored to both SIDs; left only when there is no second SID.
- Page-style .WDS files (e.g. HEAVENIS on dcstarcpr-e-h.d81): full-screen PETSCII pages separated by 0 bytes,
  with run-length codes (01 n = repeat the next character n times), one page per FLG. Today only line-style
  lyrics are shown; page files load without crashing (fixed 2026-11-30) but show no text. Needs its own viewer.
  0.99a: files starting with $FF are detected; Info says LYRICS FORMAT NOT SUPPORTED and F1 stays grey.

## Self-starting loader (LOAD"*",8,1 runs by itself)
- Idea (2026-11-30): a small first file that loads low (around $0300) and takes over the $0302 BASIC idle vector
  so it starts without RUN; the normal SIDAMP file (10 SYS stub) stays for LOAD"SIDAMP",8 + RUN.
- Must avoid $02A7-$02BF (boot hand-off to MAIN). Low priority: VICE and the C64U autostart, and Shift+RUN/STOP
  loads and runs anyway.

## Songs over 16K (after 1.0)
- 1.0 plays songs up to 16K (MUS + STR in $0801-$47FF); the largest known (FORESIDE2) is 15,996 bytes.
- Options: (1) move parts of MAIN under the ROMs to grow the buffer to ~20-24K for everyone;
  (2) let the engine fetch song bytes from the REU like 0.98's patch (limit = REU size, slower heavy frames,
  needs a new A/B pass); (3) both. Lyrics (.WDS) use their own 5K buffer and do not count against the 16K.

## .SAX v2 (after 1.0)
- v1 (now) packages Sidplayer music. v2 keeps the same container and adds: Sidplayer AND a newer, tracker-friendly
  song type; up to 8 SIDs; proper metadata; a TYPE (TY) section naming the kind of music inside. No TY = Sidplayer,
  so every v1 file is already a valid v2 file (rule reserved in SAX-FORMAT.md).
- Don't deviate too far from what made it Sidplayer, but tailor to trackers: "Sidplayer, extended" (instruments by
  number, an order/pattern list, finer tempo, per-note effects), with trackers coming in through an import tool,
  so the C64 keeps one engine.
- **Hard line: every music type must be playable on a Commodore machine.** No type without a Commodore player.
  Plan a "needs" field (REU, C64U, SID count) so a C64 player can say up front why a file won't play.
