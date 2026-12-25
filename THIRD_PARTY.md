# Third-party material

The port ships no data from the game or from other projects. It finds the game's functions in
the executable and modules on the player's disc.

## Linked libraries

- gekko-recomp (recompiler, runtime and frontend): GPL-3.0, `licenses/LICENSE.gc-recomp.txt` in the package.
- Starlet (GameCube/Wii renderer and console services): GPL-3.0, `licenses/LICENSE.starlet.txt` in the package.
- [sbc-port-overlay](https://github.com/Producdevity/sbc-port-overlay) (settings menu and performance overlay, through gekko-recomp): MIT,
  `licenses/LICENSE.sbc-port-overlay.txt` in the package. It includes the [Spleen](https://github.com/fcambus/spleen)
  font: BSD-2-Clause, `licenses/LICENSE.spleen.txt` in the package.
- zstd (Zstandard decompression, through Starlet's `third_party/zstd`): BSD,
  `licenses/LICENSE.zstd.txt` in the package.
- SDL2, OpenGL ES and the C/C++ runtime come from the device and are not shipped.
