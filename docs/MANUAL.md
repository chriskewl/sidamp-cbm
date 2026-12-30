# SIDAmp manual

SIDAmp plays CGSC songs from Compute!'s Sidplayer: `.MUS` files, their stereo `.STR` partners and `.WDS`
lyrics, and `.SAX` files that hold all of a song in one file. Press **F7** on the playlist, or **H** (or
**?**) on the other screens, for the help page for that screen. This manual describes **v1.0 R2**.

## Starting

```
LOAD"SIDAMP",8
RUN
```

(Shift+RUN/STOP, JiffyDOS, VICE autostart and the C64 Ultimate's run option work too.)

The start-up screen loads SIDAmp's parts and checks your machine: REU, Ultimate command interface, drive, CPU
speed, settings file and SID chips. Without a `SIDAMP.INI`, SIDAmp searches for a second SID and uses the
first one it finds; if there is none, everything plays in mono on SID 1.

SIDAmp runs on a C64, or a C128 in 64 mode (type `GO64` first).

## Playlist

| Key | Action |
|---|---|
| Cursor keys / joystick | choose a song |
| RETURN / fire | play it, or open a folder |
| + / − | next / previous page |
| F1 | play |
| F2 | read the disk again |
| F3 | play a random song |
| F4 | favorites / all songs |
| F5 | Config |
| F6 | about SIDAmp |
| F7 | help |
| F8 | quit |
| A – Z, 0 – 9, SPACE | find a name: type its first letters. DEL takes one back |
| HOME | the top folder, or your Music Folder in Ultimate mode |
| C= HOME | make this folder your Music Folder (Ultimate mode) |
| * | add / remove the song as a favorite (a red heart marks it) |

Favorites are saved to `SIDAMP.FAV` on the disk when you leave the screen. Removing the last one deletes the
file and returns you to the playlist. With an REU, F4 lists every favorite in a big folder, not only the ones on this page.

The letters down the right edge are an A-Z index: the lit ones are on this page.

### Folders

On drives with folders (SD2IEC, CMD drives, 1581 partitions, the Ultimate's SoftIEC), folders are listed
first; RETURN opens one and `← UP` goes back. With **Next folder** on (Config), SIDAmp moves on to the next
folder when a folder's songs run out.

Big folders are shown 60 names at a time; + and − go from page to page. An REU keeps the list, so changing pages
is quick. The song counter counts the whole folder.

### Ultimate mode

On a C64 Ultimate, Ultimate 64 or Ultimate II+, SIDAmp can read music straight from the Ultimate's own storage (USB,
SD or FTP) through its command interface. It's much faster than the Software IEC drive, and long names work. It
needs an REU and the Command Interface turned on in the Ultimate's menu.

1. In Config, set **Music drive** to ULTIMATE, save with F1, then restart SIDAmp.
2. Open the folder with your music and press C= HOME. That's your Music Folder: SIDAmp starts there, and HOME goes
   back to it.

FTP folders stop at about 240 names because of a bug in the Ultimate's firmware. Use USB or SD for big folders.

## Now Playing

| Key | Action |
|---|---|
| Cursor keys / joystick, RETURN / fire | choose and press a button |
| Z | previous song |
| X | restart the song |
| C / SPACE | play / pause |
| V | next song |
| B, F7, ← | eject: back to the playlist |
| N | shuffle on / off |
| M | play mode (see below) |
| 1 – 9 | speed, 5 = 100% |
| < / > | back / forward 10 seconds (needs a fast CPU) |
| * | add / remove favorite |
| F1 | lyrics |
| F3 | keyboard view |
| F5 | song info |
| F2 | play a random song |
| H, ? | help |

### Play modes

| Mode | What happens |
|---|---|
| LOOP ALL | repeat the whole list |
| LOOP 1 | repeat this song |
| ALL ONCE | play every song once, then stop |
| TO END | play to the end of the list |
| 1 SONG | play this song, then stop |

### Lyrics, keyboard view and song info

F1 shows the lyrics: the line being sung is yellow, sung lines are dark grey (see **Lyric style** in Config).
Lyrics advance the way Mark Dickenson's Stereo Player does. F3 shows a keyboard with the notes being played.
F5 shows the song's files, tags, time, lyric line and speed; the speakers light up as each SID voice plays.
B, F7 or ← goes back to the player. The playback keys above keep working on these screens.

Lyrics in the standard Compute! format (one line per verse line, up to 38 characters) are supported, up to
3,840 bytes and 255 lines; longer lyrics end with a line that says LYRICS CUT. Full-screen "page" lyrics files
show *FORMAT NOT SUPPORTED* on the info screen.

## Config

Up/down chooses a setting, left/right changes it, + / − pages. F1 saves `SIDAMP.INI` to the SIDAmp disk, F3
undoes unsaved changes, F7 restores the defaults, H shows help, ← goes back. The two lines above the keys
explain the setting you are on.

| Setting | Values (defaults in bold) | What it does |
|---|---|---|
| 2nd SID address | $D420-$D7E0, $DE00-$DFE0, NONE (**found at start-up**) | where the second SID answers ($DF00-$DFE0 is hidden when an REU is found) |
| Music drive | **the drive SIDAmp loaded from**, any drive that answers, ULTIMATE | the drive songs are read from. ULTIMATE needs an REU and a restart; your Music Folder shows below it |
| Use REU | OFF, **ON** | keep loaded songs in the REU for fast replays; big songs need it |
| Shuffle | **OFF**, ON | play songs in random order |
| Play mode | **LOOP ALL**, LOOP 1, ALL ONCE, TO END, 1 SONG | see Play modes |
| Lyrics | OFF, **ON**, AUTO | ON shows lyrics on F1; AUTO opens them when a song starts |
| Lyric style | **HIGHLIGHT**, MARKERS, REVERSE | how the line being sung is shown |
| Autostart | OFF, 5-120 SEC (**30 SEC**) | play after start-up if no key is pressed |
| Idle play | **OFF**, 1-10 MIN | start playing when the playlist is left alone |
| Screen saver | OFF, **LOGO**, SONG, TIME | what the saver shows (TIME needs an Ultimate clock) |
| Saver delay | 1, **2**, 5, 10 MIN | idle time before the saver starts |
| Button cursor | SOLID, FLASH 5, FLASH 10, FLASH, **BAR** | how Now Playing marks its cursor |
| Save song times | OFF, **ON** | keep learned song lengths on disk (`SONGTIME`) |
| Gapless | **OFF**, ON | end the song when the music stops, even if the lyrics run longer |
| Next folder | **OFF**, ON | when a folder ends, play the next one |
| Learn song times | RETURN | times every song so the time bars are full (about 30 seconds a song on a stock C64) |

## Files on the disk

| File | What |
|---|---|
| `SIDAMP` | the program (load and run this) |
| `*.OBJ` | SIDAmp's parts, loaded at start-up (`PAGER.OBJ` is for big songs) |
| `SIDAMP.INI` | your settings (written by Config) |
| `SIDAMP.FAV` | your favorites |
| `SONGTIME` | learned song lengths |
| `NAME.MUS`, `NAME.STR`, `NAME.WDS` | a song, its stereo part and its lyrics |
| `NAME.SAX` | a whole song in one file: music, lyrics, tags and pictures (see [SAX-FORMAT.md](SAX-FORMAT.md)) |
| `STUDIO` | SIDAmp Studio, the editor for titles, lyrics and lyric timing (settings in `STUDIO.INI`) |

Older builds used `SIDAMP.CFG`; it is no longer read and can be deleted.

### Song sizes

- Songs up to 12K (the `.MUS` and `.STR` together) play on any C64.
- Bigger `.MUS`/`.STR` songs play with an REU, up to 32K a part.
- `.SAX` songs play up to 12K; bigger ones show SONG TOO BIG (12K MAX).
- Lyrics have their own space and don't count.

## Hardware notes

- **Second SID:** any address SIDAmp offers in Config. Mono songs play on both SIDs. Don't set it to an address
  a cartridge or modem uses.
- **REU:** any size; used as a song cache and for big songs.
- **Turbo CPUs** (C64 Ultimate / Ultimate 64 turbo registers, or a manual turbo): SIDAmp keeps the music at
  the right speed and uses the extra speed for skipping. Disk writes are done at 1 MHz.
- **RESTORE** does nothing in SIDAmp, so RUN/STOP + RESTORE doesn't exit; use F8 to quit, or reset.
