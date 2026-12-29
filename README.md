# New Super Mario Bros. Wii Linux ARM

A [PortMaster](https://portmaster.games) port of New Super Mario Bros. Wii for
Linux ARM handhelds, without an emulator.

<p align="center"><img src="docs/screenshot.jpg" alt="New Super Mario Bros. Wii, World 1-1" width="480"></p>

You need your own copy of the game: USA (`SMNE01`) as an RVZ or WIA image.
Install steps and controls are in the
[package README](packaging/ports/nsmbw/README.md).

On the first launch, [gekko-recomp](https://github.com/Producdevity/gekko-recomp)
translates the game's code from your disc to ARM code. Graphics, sound, input and
disc access go through [Starlet](https://github.com/Producdevity/starlet).

This is an unofficial fan project, not affiliated with Nintendo.

## Status

The port draws 30 frames per second; the original draws 60. Game speed is the same.

| Device | Speed |
|--|--|
| H700 (RG35XX H, RG35XX SP, RG40XX H) | Full speed in most levels. 1-4, 2-4, 4-1 and 8-7 average 98-99%, with drops to 89-96%. |
| RK3568 (RG DS, ROCKNIX) | World 1-1 runs at full speed; no other level was measured. |
| RK3326 (R36S) | 2-4 averages about 82% of full speed, 5-4 about 88%. |

- Tested: all levels that have a hint movie, the world maps, the menus, saving
  and the credits.
- Not supported: multiplayer. The port connects only one controller.
- The game rumbles if the firmware offers the handheld's motor to games.
- The first launch takes about 50 seconds on an H700.

## Layout

- `src`: the port's entry point.
- `third_party/gc-recomp`: gekko-recomp, which includes Starlet and the
  [settings menu and performance overlay](https://github.com/Producdevity/sbc-port-overlay).
  `-DGC_RECOMP_DIR=/path` builds against another checkout.
- `packaging/ports/nsmbw`: the PortMaster launcher and package files.
  `nsmbw/layout.list` names the functions to
  [place together in memory](https://github.com/Producdevity/gekko-recomp#placing-a-games-hot-code-together).
- `tools/package-portmaster.sh`: builds the PortMaster zip.

## Build

Clone with the submodules:

```sh
git clone --recurse-submodules https://github.com/Producdevity/nsmbw-linux-arm-port.git
```

Cross-compile with clang and a Debian bullseye arm64 sysroot that has the SDL2
and GLES 3 development files:

```sh
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_TOOLCHAIN_FILE=third_party/gc-recomp/cmake/aarch64-linux.cmake \
  -DGC_SYSROOT=<sysroot> -DGC_CLANG=<clang> -DGC_CLANGXX=<clang++> -DGC_LLD=<ld.lld> \
  -DSTARLET_GLES_INCLUDE_DIR=<sysroot>/usr/include \
  -DSTARLET_GLES_LIBRARY=<sysroot>/usr/lib/aarch64-linux-gnu/libGLESv2.so
cmake --build build --target nsmbw
```

### Profile-guided optimization

Release builds also pass `-DGC_PROFILE_USE=<file>.profdata`, a profile from an
instrumented build (`-DGC_PROFILE_GENERATE=ON`, see
[gekko-recomp's README](https://github.com/Producdevity/gekko-recomp#profile-guided-optimization))
that played World 1-1.

## Package

```sh
tools/package-portmaster.sh build dist
```

`dist/nsmbw.zip` installs like any PortMaster port.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

GPL-3.0, see [LICENSE](LICENSE). Libraries and their licenses are listed in
[THIRD_PARTY.md](THIRD_PARTY.md). The license doesn't cover the code translated
from your disc.
