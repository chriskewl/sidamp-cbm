# SIDAmp 64 manual

SIDAmp plays CGSC songs from Compute!'s Sidplayer: `.MUS` files, their stereo `.STR` partners and `.WDS`
lyrics. Press **F5** on any screen for the help page for that screen.

## Starting

```
LOAD"SIDAMP",8
RUN
```

(Shift+RUN/STOP, JiffyDOS, VICE autostart and the C64 Ultimate's run option work too.)

The start-up screen loads SIDAmp's parts and checks your machine: REU, Ultimate command interface, drive, CPU
speed, settings file and SID chips. Without a `SIDAMP.CFG`, SIDAmp searches for a second SID and uses the
first one it finds; if there is none, everything plays in mono on SID 1.

SIDAmp 64 runs on a C64, or a C128 in 64 mode (type `GO64` first).

## Playlist

| Key | Action |
|---|---|
| Cursor keys / joystick | choose a song |
| RETURN / fire, F1 | play it |
| + / − | next / previous page |
| F2 | read the disk again (and switch drives, see Config) |
| F3 | play a random song |
| F4 | favorites / all songs |
| * | add / remove the song as a favorite |
| F5 | help |
| F6 | about SIDAmp |
| F7 | Config |
| F8 | quit |
| C= + D | debug panel (debug builds) |

Favorites are saved to `SIDAMP.FAV` on the disk when you leave the screen. Removing the last one deletes the
file and returns you to the playlist.

## Now Playing

| Key | Action |
|---|---|
| Cursor keys / joystick, RETURN / fire | choose and press a button |
| Z / X / C | previous / play / pause |
| B / V | next / eject (back to the playlist) |
| S | shuffle on / off |
| R | play mode (see below) |
| 1 – 9 | speed, 5 = 100% |
| < / > | back / forward 10 seconds (needs a fast CPU) |
| * | add / remove favorite |
| F1 | lyrics |
| F2 | play a random song |
| F3 | song info |
| F5 | help |
| F7 / ← | back to the playlist |

### Play modes

| Mode | What happens |
|---|---|
| LOOP ALL | repeat the whole list |
| LOOP 1 | repeat this song |
| ALL ONCE | play every song once, then stop |
| TO END | play to the end of the list |
| 1 SONG | play this song, then stop |

### Lyrics and song info

F1 shows the lyrics: the line being sung is yellow, sung lines are dark grey. F3 shows the song's files, time,
lyric line and speed; the speakers light up as each SID voice plays. F1 or F7 goes back to the player. The
playback keys above keep working on both screens.

Lyrics in the standard Compute! format (one line per verse line, up to 38 characters) are supported.
Full-screen "page" lyrics files show *FORMAT NOT SUPPORTED* on the info screen.

## Config

Up/down chooses a setting, left/right changes it. F1 saves `SIDAMP.CFG` to the SIDAmp disk, F3 undoes unsaved
changes, F7 restores the defaults, ← goes back.

| Setting | Values (default in bold) | What it does |
|---|---|---|
| 2nd SID address | $D420-$D7E0, $DE00-$DFE0, NONE (**found at start-up**) | where the second SID answers |
| Music drive | **the drive SIDAmp loaded from** | the drive songs are read from |
| Use REU | OFF, **ON** | keep loaded songs in the REU for fast replays |
| Shuffle | **OFF**, ON | play songs in random order |
| Play mode | **LOOP ALL**, LOOP 1, ALL ONCE, TO END, 1 SONG | see Play modes |
| Lyrics | OFF, **ON**, AUTO | ON shows lyrics on F1; AUTO opens them when a song starts |
| Autostart | OFF, 5-120 SEC (**30 SEC**) | play after start-up if no key is pressed |
| Idle play | **OFF**, 1-10 MIN | start playing when the playlist is left alone |
| Screen saver | OFF, **LOGO**, SONG, TIME | what the saver shows (TIME needs an Ultimate clock) |
| Saver delay | 1, **2**, 5, 10 MIN | idle time before the saver starts |
| Button cursor | SOLID, FLASH 5, FLASH 10, FLASH, **BAR** | how Now Playing marks its cursor |
| Save song times | OFF, **ON** | keep learned song lengths on disk (`SONGTIME`) |

## Files on the disk

| File | What |
|---|---|
| `SIDAMP` | the program (load and run this) |
| `*.OBJ` | SIDAmp's parts, loaded at start-up |
| `SIDAMP.CFG` | your settings (written by Config) |
| `SIDAMP.FAV` | your favorites |
| `SONGTIME` | learned song lengths |
| `NAME.MUS`, `NAME.STR`, `NAME.WDS` | a song, its stereo part and its lyrics |

Songs up to 16K (the `.MUS` and `.STR` together) can be played. Lyrics have their own space and don't count.

## Hardware notes

- **Second SID:** any address SIDAmp offers in Config. Mono songs play on both SIDs.
- **REU:** any size; used as a song cache.
- **Turbo CPUs** (C64 Ultimate / Ultimate 64 turbo registers, or a manual turbo): SIDAmp keeps the music at
  the right speed and uses the extra speed for skipping. Disk writes are done at 1 MHz.
