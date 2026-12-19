# The .MUS format and engine behavior

What SIDAmp's clean-room engine implements. It was written from Compute!'s *Music System* book (the musical
meaning of each command) and from black-box tests: hand-made songs played on the original player, with every
SID register write logged and compared frame by frame. No original player code was used.

## File layout

A `.MUS` (and its stereo partner `.STR`) is a C64 program file:

- 2 bytes: load address (ignored by SIDAmp)
- 6 bytes: lengths of voice 1, 2 and 3 (little-endian)
- the three voices, one after another; each ends with `01 4F` (HLT)
- a text block (the credits shown on Now Playing), PETSCII, 0-terminated (up to 5 lines of up to 32 characters;
  some files leave out the 0 - SIDAmp reads the credits to the end of the file)

Each voice is a list of 2-byte events. The low two bits of byte 1 select the kind.

## Notes (byte 1 bits 1-0 = 00)

| Bits | Meaning |
|---|---|
| byte 1 bit 7 | triplet (×2/3) |
| byte 1 bit 6 | tie to the next note |
| byte 1 bit 5 | dot (×1.5); dot + triplet together = double dot (×1.75) |
| byte 1 bits 4-2 | duration: 2 whole, 3 half, 4 quarter, 5 eighth, 6 16th, 7 32nd, 1 utility (UTL), 0 absolute |
| byte 2 bits 7-6 | accidental: 00 double sharp, 01 sharp, 10 natural, 11 flat |
| byte 2 bits 5-3 | 7 − octave |
| byte 2 bits 2-0 | note C D E F G A B = 1-7, 0 = rest |

Durations are in jiffies: a whole note lasts TEM-derived frames; dotted adds half, double-dotted adds half then
a quarter (each rounded down); triplets take 2/3 (rounded down).

### Pitch

Octave 6 frequencies are `floor(f × 2^24 / 1022727)` for equal temperament, lower octaves shift right.
Octave 7 has its own table: 34334 36376 38539 40830 43258 45830 48556 51443 54502 57743 61176 64814.
Transposed notes above octave 7 drop by octaves; below octave 0 they rise by octaves.

## Commands with byte 1 = `01`

Byte 2's low nibble selects the command:

| Byte 2 | Command |
|---|---|
| `x0` | DCY decay |
| `x2` | CAL call a phrase |
| `x6` | DEF define a phrase |
| `x8` | RLS release |
| `xA` | RES resonance |
| `xE` | VOL volume |
| low 3 bits `100` | ATK (bit 7 clear) / SUS (bit 7 set), value = bits 6-4 « 1 \| bit 3 |
| low nibble 7 | WAV (bit 4 clear) / F-M filter mode (bit 4 set), value bits 7-5 |
| low nibble 3 or B | BMP volume ±1 (high nibble 0), or flags FLT / RNG / SNC / F-X / 3-O (high nibble 1-5); bit 3 = on / down |
| `0F` | TAL |
| `2F` | END |
| `4F` | HLT (end of voice) |

## Other commands (byte 1 ≠ `01`)

| Byte 1 | Command |
|---|---|
| bits 1-0 = 11 | POR portamento (14 bits) |
| low nibble 2 | P-W pulse width (12 bits) |
| low nibble 6 | by high nibble: 0 TEM, 1 UTL, 2 PNT, 3 HED, 4 FLG, 5 P-S, 6 F-S, 7 VDP, 8 VRT, 9 AUT, A TPS, B AUX |
| low nibble A | DTN detune: bits 7-5 of byte 1 = value bits 10-8, byte 2 = bits 7-0, byte 1 bit 4 = sign (−2048) |
| low nibble E | bit 4 clear: F-C filter cut-off (11 bits); `x1 1110` MEA (measure); `11 1110` JIF tempo fine-tune |

- **TPS:** positive: `12 × (7 − bits 3-1) + bits 7-4`; negative (bit 0 set): `−(12 × bits 3-1 + 11 − bits 7-4)`.
- **JIF:** `J = signed(byte 2) × 4 + (byte 1 » 6)`; timer period = base + J × 64 cycles (base 16421 on PAL).

## Engine behavior

Defaults: TEM 144, UTL 12, attack/decay $20, sustain/release $F5, PNT 4, waveform $40 (pulse), pulse width
2048, filter register $17 = 8, volume 8. The engine writes all 25 SID registers every frame.

- **Gate:** on at the start of a note that isn't tied from the previous one; off when the frames left ≤ PNT
  and the note is at least max(1, HLD) frames old; never off in a note's first frame.
- **Pulse width:** P-W is reloaded at an untied note start only while P-S ≠ 0. P-S sweeps from the note's
  second frame, not on rests, with 16-bit wrap.
- **Portamento (POR):** at every note start the glide begins from the previous target. A per-voice direction is
  kept: up if the new target is higher, down if lower, unchanged if equal. Steps wrap at 16 bits; up stops
  when the result ≥ target, down when ≤ target (a wrapped result is not stopped). The frame that reaches the
  target is a hold frame. A rest during an unfinished glide jumps to the target.
- **Vibrato:** the phase moves ±1 per frame (not on a note's first frame, not while VDP = 0); the depth is
  latched when the phase is 0; direction flips at ±VRT; offset = phase × latched depth. During a glide (also
  on its gate-off frames) the phase is frozen and the offset kept. VDP 0 gives no offset. A gate-off on a
  note that isn't gliding resets the phase; rests and new notes don't.
- **Filter:** F-C n writes `$16 = n & 255`, `$15 = n >> 8` and stops any sweep. While F-S ≠ 0 the sweep value v
  is written instead (`$15 = v & 7`, `$16 = v >> 3`). F-S belongs to the voice that issued it: that voice's untied note starts restart the sweep from F-C « 3,
  and each of its non-rest frames adds F-S. AUT belongs to the voice that issued it: at its untied notes,
  cut-off = a + (5n + 1) // 3. FLT is not needed for either.
- **Flags:** RNG and SNC are control register bits 2 and 1; 3-O is $18 bit 7; BMP changes the volume by 1.
- **Phrases:** DEF/CAL with a 4-deep call stack per voice; phrases are shared by all voices of a file.
  HED keeps one slot per voice.

## References

- **SID/PSID (Various SIDPlay / PlaySID Formats)**, document revision 1.2 (March 15, 2004), contributors LaLa and
  Peter Weighill: <http://unusedino.de/ec64/technical/formats/sidplay.html>. Mostly the PSID/RSID `.SID` header;
  its "MUS files" section gives the `.MUS`/`.STR` layout above (load address, three voice lengths, voice data
  ending in HALT `01 4F`, then the credits). PSID `flags` bit 0 marks a `.SID` that carries Sidplayer MUS data
  with no player of its own.
