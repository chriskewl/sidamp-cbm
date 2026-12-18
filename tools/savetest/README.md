# SAVETEST

A small C64 test for one question: are saves made at turbo speed reliable?
Written while chasing SIDAmp settings files that came out corrupted when they
were saved with the C64U's turbo on (and were fine at 1 MHz).

It writes a 2 KB pattern file (`SAVETEST.TMP`) 20 times with the CPU fast,
reads each one back at 1 MHz and checks every byte. Then it does the same 20
times with the CPU at 1 MHz, and scratches the file.

- Fast means the C64U / Ultimate 64 turbo registers (`$D031`: the speed set in
  the menu, or 48 MHz if it's set to 1 MHz) or a SuperCPU at 20 MHz.
- A stock C64 runs only the 1 MHz pass.
- It uses the drive it was loaded from (8 if none), through the KERNAL, so it
  tests whatever that drive is: a real drive, the Ultimate's IEC drive or its
  Software IEC folder.

## Running it

```
LOAD"SAVETEST",8
RUN
```

## The result

For a person: the border turns **green** with `RESULT: PASS` when every run
matched, or **red** with `RESULT: FAIL` when any run was bad. Each pass also
prints `n BAD OF 20`.

For an automated test, three bytes in the tape buffer:

| Address | Value |
|---|---|
| `$033C` | bad runs at fast speed (0-20; 0 on a stock C64) |
| `$033D` | bad runs at 1 MHz (0-20) |
| `$033E` | `$00` while running, `$01` PASS, `$FF` FAIL |

A run counts as bad when the save reports an error, the load fails or comes
back the wrong length, or any byte differs.

## Building

```
acme -f cbm -o savetest.prg savetest.asm
```

Needs [ACME](https://sourceforge.net/projects/acme-crossass/). `savetest.prg`
is included, built from this source.

License: GPL-3.0, like the rest of this repository.
