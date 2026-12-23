# New Super Mario Bros. Wii

A native port of New Super Mario Bros. Wii for Linux AArch64 handhelds. The package holds no
game code: the first launch translates the game's code from your own disc with gekko-recomp and
keeps the result in `nsmbw/cache`.

## Installation

Copy your disc image of New Super Mario Bros. Wii (USA, SMNE01) into `nsmbw/gamefiles`.
Accepted: `.rvz` as Dolphin saves it by default (Zstandard) or uncompressed, and `.wia`.
Convert an ISO or WBFS image to RVZ with Dolphin first.

Saves are kept in `nsmbw/saves` in the layout of the console's internal memory.

## Controls

The handheld stands in for a Wii Remote held sideways. Buttons are named by position, since
handhelds print different labels on them.

| Handheld | Wii Remote (sideways) |
|--|--|
| D-Pad, left stick | D-Pad |
| Bottom face button | 2 (jump) |
| Left or top face button | 1 (run, fireball) |
| Right face button, R2 | Shake (spin jump, pick up) |
| L1, L2 | A |
| R1 | - |
| Start | + (pause) |

PortMaster's exit chord (usually Select + Start) quits.

## Notes

- Requires OpenGL ES 3.1 and glibc 2.27 or newer.
- The first launch translates the game's code and prepares its shaders (about 40 seconds on an
  H700). Loading the world map and the levels pauses the game for up to 3 seconds the first time
  while their code is translated.
- `nsmbw/log.txt` holds the log of the last run.

## Thanks

- Translation: [gekko-recomp](https://github.com/Producdevity/gekko-recomp) (GPL-3.0). Rendering and
  console services: [Starlet](https://github.com/Producdevity/starlet) (GPL-3.0). RVZ
  decompression: zstd (BSD).

This is an unofficial fan project, not affiliated with Nintendo.
