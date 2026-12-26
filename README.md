# New Super Mario Bros. Wii Linux ARM

New Super Mario Bros. Wii running natively on Linux ARM handhelds through
[PortMaster](https://portmaster.games). On the first launch
[gekko-recomp](https://github.com/Producdevity/gekko-recomp) translates the game's
code from your own disc into ARM code and saves it on the device.
[Starlet](https://github.com/Producdevity/starlet) draws the game, reads the
disc and stands in for the console's services.

You need your own copy of the game: USA (`SMNE01`) as an RVZ or WIA image.
Install steps and controls are in the
[package README](packaging/ports/nsmbw/README.md).

This is an unofficial fan project, not affiliated with Nintendo.

## Status

The game runs at full speed on an H700 handheld (Mali-G31) and draws 30 frames
per second. The slowest levels measured (1-4, 2-4, 4-1 and 8-7) average 98-99%
of full speed, and their busiest seconds drop to 92-98%. On an RK3326 (R36S),
2-4 and 5-4 ran at a little over half speed with an earlier version.

All levels with a hint movie, the world maps, the menus, saving and the credits
have been run. The multiplayer modes have not been tested.

The first launch takes about 50 seconds on an H700: 10 to 12 seconds to
translate the game's code, the rest to prepare its shaders.

## Layout

- `src`: the port's entry point.
- `third_party/gc-recomp`: the pinned recompiler and runtime, with Starlet and
  the [settings menu and performance overlay](https://github.com/Producdevity/sbc-port-overlay)
  inside it. `-DGC_RECOMP_DIR=/path` builds against another checkout.
- `packaging/ports/nsmbw`: the PortMaster launcher and package files.
  `nsmbw/layout.list` tells the device which functions to
  [place together](https://github.com/Producdevity/gekko-recomp#placing-a-games-hot-code-together).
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
that played World 1-1. An earlier profile from six levels saved 2-9% of CPU
time per frame on an H700.

## Package

```sh
tools/package-portmaster.sh build dist
```

`dist/nsmbw.zip` installs like any PortMaster port.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

GPL-3.0, see [LICENSE](LICENSE). gekko-recomp and Starlet are GPL-3.0 and the
Zstandard decoder is BSD. Details are in [THIRD_PARTY.md](THIRD_PARTY.md). Code
translated from your disc stays the game's and isn't covered by this license.
