# Changelog

Dates are the day each build was cut (US Central time). Versions before 1.0 were test builds and were not released.

## 1.0 (unreleased)

First public release.

## 1.0 R2 (2026-12-30)

Third release candidate: big folders, music straight from the Ultimate's own storage, and fixes. See the R2 release for downloads and the tester notes.

- A-Z index: the letters down the right edge of the playlist show where you are. Type a name to jump to it (A-Z, 0-9 and SPACE; DEL takes one back). On the playlist, letters search now, so help is on F7 only (not H or ?), quit on F8 only, and SPACE doesn't play.
- Big folders: folders of any size can be browsed, 60 names at a time (R1 stopped at 144). With an REU, going from page to page doesn't read the drive again.
- Ultimate mode: Music Drive in Config can be ULTIMATE. SIDAmp then reads music straight from the Ultimate's own storage (USB, SD, FTP) through its command interface, with long folder names and big folders, and keeps favorites and song times there.
- Favorites in big folders: favorites on other pages are kept when you save on this one, and F4 FAVS lists every favorite in the folder (F4 LIST goes back).
- Fixed (Ultimate mode): SIDAmp could freeze, or show garbled bars, after playing a run of songs and then pressing F4, saving a favorite or moving to the next folder. Each song's stereo (.STR) place was stored on top of the favorites code.
- Fixed (Ultimate mode): two waits on the Ultimate's answers could hang: one waited for a reply that sometimes never comes, the other could read the Ultimate's state back before it had taken SIDAmp's acknowledgment (at 64 MHz).
- Fixed: an interrupt arriving while the KERNAL was switched out could repeat forever; it is now acknowledged.
- Faster (Ultimate mode): folders are read with the turbo on, since nothing goes over the serial bus. Moving to the next folder was taking around 40 seconds with big folders.
- Fixed: removing a favorite from Now Playing while in the favorites view left a duplicate at the end of the list.
- Music Folder (Ultimate mode): C= HOME in the playlist makes the folder you're in the Music Folder, HOME goes back to it, and SIDAmp starts there. It's saved in SIDAMP.INI (`MUSICFOLDER=/Usb1/CGSC/`) and shown in Config under Music Drive. With none set, or if it isn't there, the playlist starts at the Ultimate's list of drives. ← UP also goes above the Music Folder. The Ultimate leaves /ftp out of its list of drives; to use a folder there, type its path in SIDAMP.INI.
- HOME in the playlist goes to the top folder on every drive.
- SONG n/N counts the whole folder in big folders (it counted the 60 names on the page).
- Ultimate mode: songs with long names that shorten to the same 16 characters each get their own name now (the later ones end in 2 to 9), and their stereo and lyrics files stay with them. Before, only the first of them would play.
- After a start from FTP or another place no drive can reach, saving the settings works without setting up a Software IEC partition (Ultimate's command interface).
- Fixed: a favorite added just before opening another folder was saved into that folder, over the favorites already there. R1 has this bug too.
- Fixed: with NEXT FOLDER on, the keyboard and Song Info screens dropped back to Now Playing while the next folder's song loaded, and Song Info came back garbled.
- Lyrics, keyboard and Song Info stay up when NEXT FOLDER moves on to the next folder.
- Fixed: a screen saver that came up on the playlist stopped the Idle Play countdown.
- The build date and time are on the start-up screen, in About, on the Logo screen saver and in SIDAmp Studio. About shows the build number too, for bug reports; it no longer has the lightning bolt.
- Each zip has a README.txt that explains the files.
- Config says to restart SIDAmp after choosing ULTIMATE as the Music Drive.
- The .cfg for the Ultimate turns on the turbo registers on the Ultimate 64 too (they have another name there).
- Known issue (Ultimate firmware, not SIDAmp): folders on an FTP drive (/ftp/...) stop listing after about 240 entries, both in Ultimate mode and through the Software IEC drive. Seen on C64 Ultimate firmware 1.2.1 and an Ultimate 64-II with 3.16. It's fixed in the firmware's source ([issue #1230](https://github.com/GideonZ/1541ultimate/issues/1230)) and will come with a later firmware. USB isn't affected, so use USB for big folders until then.

## 1.0 R1 (2026-12-18)

Second release candidate: the fixes from R0 testing. See the R1 release for downloads and the tester notes.

- Keyboard view (F3): leaving it no longer stops SIDAmp (BRK AT $036x). Songs without lyrics get a clean footer, a grey F1 LYRICS that does nothing, and the status bar under the time; a song without lyrics followed by one with lyrics switches to the right character set.
- Running time: songs converted from PAL SIDs (JIF) show the right time (R0 showed about 20% short). Times learned for them in R0 are off and are learned again.
- C64U / Ultimate: starting from the file browser works with the Software IEC drive on; SIDAmp finds its own folder (up to 3 levels deep). With it off, it says how to start instead.
- Folders: switching drives keeps your place, and a drive already in a folder shows ← UP. Folder names of 16 characters or more open.
- NEXT FOLDER: moving on from the Lyrics or keyboard screen lands on a clean Now Playing screen; the playlist comes back after a move under the screen saver; NEXT names the next folder (it said UP), or says NEXT FOLDER at the 3-level limit.
- Fixed: F8 QUIT TO BASIC froze SIDAmp after lyrics had been shown.
- Fixed: Config save on the .D81 and .D64 gave error 72 (disk full).
- Lyrics titles that start with a π, cursor left and space (48 CGSC songs) show clean, without the π and the quotes.
- The screen saver moves up and down again (it stayed on the top line).
- C64U / Ultimate: reading the clock no longer touches the song timer's memory.
- The song area is 11.5K (messages still say 12K): a few songs between 11.5K and 12K need an REU.
- SIDAmp Studio loads the new timer (TIMER on its loading screen); its QUIT box fits its text.
- Release packages carry the programs plus SIDAMPANTHEM.SAX and JOHNNYBGOODE.SAX only; no music test disks.
- About: RELEASE CAND. 1. Testers: James Nagle (Compute!'s Gazette) added; Bosbessen's site PETSCIIPROXY.NL.
- Docs: format references (SIDPLAY/PSID document by LaLa and Peter Weighill) in MUS_SPEC; SAX-FORMAT reserves the TY (music type) section for format version 2; IDEAS has the .SAX v2 plan.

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
