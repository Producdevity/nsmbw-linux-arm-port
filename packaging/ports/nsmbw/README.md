## Notes

Built with [gekko-recomp](https://github.com/Producdevity/gekko-recomp) (GPL-3.0),
[Starlet](https://github.com/Producdevity/starlet) (GPL-3.0) and zstd (BSD).

This is an unofficial fan project, not affiliated with Nintendo. `nsmbw/log.txt` has the log of the
last run; include it when you report a problem.

The port needs OpenGL ES 3.1 and glibc 2.27 or newer. Multiplayer isn't supported: only one controller is connected.

## Installation

1. Get a disc image of your own copy of New Super Mario Bros. Wii (USA, `SMNE01`) as `.rvz` or `.wia`.
   An RVZ has to use Dolphin's default compression (Zstandard) or none. Convert ISO and WBFS images to
   RVZ with Dolphin.
2. Copy it into `nsmbw/gamefiles`.
3. Launch New Super Mario Bros. Wii. The first launch translates the game's code and prepares
   the shaders. It takes about 50 seconds on an H700.

## Saves

Saves are in `nsmbw/saves`, in the layout of the console's internal memory.

## Controls

The controls match a Wii Remote held sideways. Buttons are listed by position because labels differ
between handhelds.

| Button | Wii Remote (sideways) |
|--|--|
| D-Pad, left stick | D-Pad |
| Bottom face button | 2 (jump) |
| Left or top face button | 1 (run, fireball) |
| Right face button, R2 | Shake (spin jump, pick up) |
| L1, L2 | A |
| R1 | - |
| Start | + (pause) |
| Menu (Guide) | Settings menu and performance overlay |
| Start + Select | Quit |

The game rumbles if the firmware offers the handheld's motor to games.

## Compile

Source and build instructions:
[nsmbw-linux-arm-port](https://github.com/Producdevity/nsmbw-linux-arm-port) (GPL-3.0).
