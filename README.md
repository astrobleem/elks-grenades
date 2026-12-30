# ELKS Grenades

An original, three-level Kroz-inspired text adventure from Big Blue Disk 2026.
Explore dungeons, collect gems and keys, clear monsters and find each exit.
The standalone COM edition uses ordinary BIOS text output and DOS keyboard
services rather than writing directly to video memory.

## Play

On real-mode ELKS, with [dos2elks](https://github.com/toncho11/w16_dos2elks)
installed, copy `bin/ROOM.COM` to your machine and run:

    dos2elks ROOM.COM

The included executable was played on ELKS using dos2elks: moving, collecting
items, whipping, throwing grenades, changing levels, retrying and exiting.

- Arrow keys or numeric keypad: move; I/J/K/M are also movement keys.
- W: whip.
- Space: throw a grenade.
- R: retry the level; N: skip to the next level.
- Esc: quit.

## Build

Use OpenWatcom v2 with its DOS 16-bit target. Set WATCOM to the toolchain
directory and run `./build.sh` from a Linux shell. The result is
`bin/ROOM.COM`.

The code is licensed under GPLv3; see LICENSE.
