## Notes

The game's code is translated by [gekko-recomp](https://github.com/Producdevity/gekko-recomp)
(GPL-3.0). [Starlet](https://github.com/Producdevity/starlet) (GPL-3.0) draws the game and stands in
for the console's services, and RVZ images are read with zstd (BSD).

This is an unofficial fan project, not affiliated with Nintendo. `nsmbw/log.txt` has the log of the
last run; include it when you report a problem.

The port needs OpenGL ES 3.1 and glibc 2.27 or newer.

## Installation

1. Get a disc image of your own copy of New Super Mario Bros. Wii (USA, `SMNE01`) as `.rvz` or `.wia`.
   An RVZ has to use Dolphin's default compression (Zstandard) or none. Convert ISO and WBFS images to
   RVZ with Dolphin.
2. Copy it into `nsmbw/gamefiles`.
3. Launch New Super Mario Bros. Wii. The first launch translates the game's code, keeps the result in
   `nsmbw/cache` and prepares the shaders, which takes about 40 seconds on an H700. Before the title
   screen the first launch pauses a few more times, for up to 3 seconds each.

## Saves

Saves are in `nsmbw/saves`, in the layout of the console's internal memory.

## Controls

The handheld stands in for a Wii Remote held sideways. Buttons are named by position, because handhelds
print different labels on them.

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

## Compile

Source and build instructions:
[nsmbw-linux-arm-port](https://github.com/Producdevity/nsmbw-linux-arm-port) (GPL-3.0).
