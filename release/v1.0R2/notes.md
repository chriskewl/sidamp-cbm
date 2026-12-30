**SIDAmp v1.0 R2** is the third release candidate for SIDAmp 1.0: a stereo Compute! Sidplayer (.MUS / .STR / .SAX) player for the Commodore 64, C64 Ultimate and Ultimate 64, with two SIDs, lyrics, folders and the SIDAmp Studio editor.

R2 is about big music collections: folders of any size, an A-Z index with search, and music read straight from the Ultimate's own storage. Please read the tester notes (PDF) first.

### Which file do I need?

- **C64 Ultimate, Ultimate 64 or Ultimate II+:** the `-softiec.zip`
- **SD2IEC, Pi1541 or VICE with a folder:** the `-iec.zip`
- **A disk image:** the `.d81` (most room) or the `.d64` (works almost everywhere)

| File | What it's for |
|---|---|
| `sidamp-cbm-v1.0R2-softiec.zip` | A folder for the Ultimate's USB stick or SD card. Program files end in `.prg` |
| `sidamp-cbm-v1.0R2-iec.zip` | The same folder without `.prg`, for SD2IEC, Pi1541 and VICE |
| `sidamp-cbm-v1.0R2.d81` | 3.5-inch disk image, 800K: 1581, SD2IEC, the Ultimate, VICE |
| `sidamp-cbm-v1.0R2.d64` | 5.25-inch disk image, 170K: 1541, Pi1541, SD2IEC, the Ultimate, VICE |
| `sidamp-cbm-v1.0R2.d71` | The same for a 1571 |
| `sidamp-cbm-v1.0R2.cfg` | Ultimate settings: REU, command interface, two SIDs and turbo. Give it the same name as the program or disk image and put it next to it |
| `SIDAmp-v1.0R2-Tester-Notes.pdf` | What's new, what to test and known issues |

Every package has the programs and two songs, SIDAMPANTHEM.SAX and JOHNNYBGOODE.SAX. There's no cartridge (`.crt`) yet; that's planned.

**Upgrading?** Replace the whole SIDAmp folder or disk; don't copy new files over old ones. Copy your SIDAMP.INI and SIDAMP.FAV over to keep your settings and favorites.

### New since R1

- **Ultimate mode:** set Music Drive to ULTIMATE in Config, and SIDAmp reads music straight from USB, SD or FTP. It's much faster than the Software IEC drive, and long names work. It needs an REU and the Command Interface.
- **Music Folder:** C= HOME makes the folder you're in your Music Folder. SIDAmp starts there, and HOME goes back to it.
- **Big folders:** any size, 60 names at a time. R1 stopped at 144.
- **A-Z index and search:** the letters on the right edge show where you are, and typing a name jumps to it. Because letters search now, help on the playlist is F7 only.
- **Favorites in big folders:** F4 shows all of them (with an REU), not only the ones on this page.
- **The song counter** counts the whole folder.
- **Next Folder** keeps you on the lyrics, keyboard or Song Info screen.
- **About** shows the build number, for bug reports.

### Fixed

- A favorite added just before opening another folder was saved into the wrong folder, over the favorites already there.
- A screen saver that came up on the playlist stopped the Idle Play countdown.
- The `.cfg` now turns on the turbo on the Ultimate 64 too.

The full list is in the [changelog](https://github.com/chriskewl/sidamp-cbm/blob/main/CHANGELOG.md).

### Known issues

- Lyrics files over 3,840 bytes or 255 lines are cut (LYRICS CUT). Planned for R3.
- .SAX songs over 12K don't play yet (big .MUS/.STR songs do, with an REU). Planned for R3.
- FTP folders on the Ultimate stop at about 240 names. That's in the Ultimate's firmware, already fixed for a later version. Use USB or SD for big folders.
- With no second SID, a stereo song may say STEREO or MONO. It plays the same either way.

### Reporting a problem

Open an issue or tell Chris on Discord: say which machine or emulator, drive or device, whether an REU was on, the disk or folder, the song, and the build number from About (F6). A photo of the screen helps a lot.

More about SIDAmp: https://chriskewl.com
