# Changelog

Dates are the day each build was cut (US Central time). Versions before 1.0 were test builds and were not released.

## 1.0 (unreleased)

First public release.

## 1.0 R0 (2026-12-13)

First release candidate, for wide testing. See the R0 release for downloads and known issues.

- Favorites are red hearts in the playlist and on Now Playing.
- Lyrics follow Stereo Player's timing: one line per tick, and the color flags (FLG 208 and up) no longer count as lines.
- Lyrics too long for SIDAmp end with a LYRICS CUT line.
- .SAX songs over 12K say SONG TOO BIG (12K MAX) instead of overwriting memory.
- Mono songs on two SIDs: the second SID plays the song itself (no more wrong notes), and Song Info shows its voices.
- Settings files renamed SIDAMP.INI and STUDIO.INI (the Ultimate treats NAME.CFG as its own settings file).
- RESTORE and cartridge NMIs (a modem at $DE00) no longer stop SIDAmp; CIA2 interrupts are switched off at boot.
- SIDAmp starts without PAGER.OBJ (BIG SONGS OFF) instead of stopping.
- Help and About: CRSR PAGE and < BACK lit on every page; time in Config, Help or About no longer counts toward the screen saver.
- Fixed: About (F6) crash on the way back; 48 MHz shown after a restart on the C64U; READING DRIVE drawn over the screen saver.
- About calls Mark Dickenson's program by its name, Stereo Player.
