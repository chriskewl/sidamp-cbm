# Changelog

Dates are the day each build was cut (US Central time). Versions before 1.0 were test builds and were not released.

## 1.0 (unreleased)

First public release.

## 0.99 (2026-11-30)

- New clean-room music engine (replaces the Compute! engine). Matches 0.98 frame by frame on every song
  that has a 0.98 recording. Six voices for two SIDs, timer-based tempo (fixes the stereo tempo running
  about 0.4% fast), C128-safe, no ROM calls.
- The whole program is now in assembly; only a two-line BASIC stub remains to start it.
- Songs up to 16K play with or without an REU.
- New defaults: lyrics ON, button cursor BAR, saver delay 2 minutes. Release disks ship without SIDAMP.CFG.
- About page: logo block with the bolt sprite and release date; a random blurb each time it opens.
- Page-style .WDS lyrics are detected and shown as "FORMAT NOT SUPPORTED" (no more freeze).
- Mono songs light both speakers on Now Playing.
- Status messages lose their "...": READING DRIVE 8, CUEING UP, SAVING, AMPING UP.
- Fixed: FLASH and BAR cursors drew in the wrong place; the playlist screen saver never started.

## 0.98

- Button cursor modes: SOLID, FLASH 5, FLASH 10, FLASH, BAR.
- Favorites: * marks songs, F4 toggles favorites / all songs; saved when you leave the screen; the file is
  removed when the list becomes empty; empty favorites drop back to the playlist with a message.
- * ADD FAV / REM FAV on Now Playing, Lyrics and Info.
- Help and About pages: +/- greyed out on the first and last page.
- Fixed: the drive LED blinking while the favorites file was checked.

## 0.9x (earlier)

- 0.90-0.97: the BASIC + assembly player: two-SID stereo, playlist and Now Playing screens, play modes
  (loop all, loop 1, all once, to end, 1 song), shuffle, tempo 50-400%, skipping with a turbo CPU,
  lyrics (.WDS) and song info views, REU song cache, song length learning (SONGTIME), screen savers (logo,
  song, time), Config screen and SIDAMP.CFG, Help, About with QR code, Greetz and Thanks pages.
