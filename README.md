# New Super Mario Bros. Wii Linux ARM

New Super Mario Bros. Wii running natively on Linux ARM handhelds through
[PortMaster](https://portmaster.games). No emulator: on first launch
[gekko-recomp](https://github.com/Producdevity/gekko-recomp) translates the game's
PowerPC code from your own disc into native AArch64 code and keeps it on the
device. [Starlet](https://github.com/Producdevity/starlet) draws the game, reads
the disc and stands in for the console's services.

You need your own copy of the game: USA (`SMNE01`) as an RVZ or WIA image.
Install steps and controls are in the
[package README](packaging/ports/nsmbw/README.md).

This is an unofficial fan project, not affiliated with Nintendo.

## Status

Early. The world map and World 1-1 run at full speed on an H700 handheld
(Mali-G31), drawing 30 frames per second. The slowest levels measured so far,
2-4 and 5-4, run at about 90% of full speed. On an RK3326 (R36S) those two run
at a little over half speed. Most other levels have not been measured yet.

The first launch translates the game's code in about 16 seconds. The first
time a module loads (the world map, then the levels), the game pauses for up
to 8 seconds while that module's code is translated.

## Layout

- `src`: the port's entry point.
- `third_party/gc-recomp`: the pinned recompiler and runtime, with Starlet and
  the [in-game menu and performance overlay](https://github.com/Producdevity/sbc-port-overlay)
  inside it. Use `-DGC_RECOMP_DIR=/path` to build against another checkout.
- `packaging/ports/nsmbw`: the PortMaster launcher and package files.
- `tools/package-portmaster.sh`: builds the PortMaster zip from a build
  directory.

## Build for a handheld

Clone with the submodules:

```sh
git clone --recurse-submodules https://github.com/Producdevity/nsmbw-linux-arm-port.git
```

Cross-compile with clang and a Debian bullseye arm64 sysroot that has SDL2 and
GLES 3 development files:

```sh
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_TOOLCHAIN_FILE=third_party/gc-recomp/cmake/aarch64-linux.cmake \
  -DGC_SYSROOT=<sysroot> -DGC_CLANG=<clang> -DGC_CLANGXX=<clang++> -DGC_LLD=<ld.lld> \
  -DSTARLET_GLES_INCLUDE_DIR=<sysroot>/usr/include \
  -DSTARLET_GLES_LIBRARY=<sysroot>/usr/lib/aarch64-linux-gnu/libGLESv2.so
cmake --build build --target nsmbw
tools/package-portmaster.sh build dist
```

`dist/nsmbw.zip` installs like any PortMaster port.

Release packages also pass `-DGC_PROFILE_USE=<file>.profdata`: a profile merged from
an instrumented build (`-DGC_PROFILE_GENERATE=ON`, see gekko-recomp's README) played
from the title through the World 1 map and World 1-1. On an H700 it saves 2-9% of
CPU per frame; the game runs the same without it.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

GPL-3.0, see [LICENSE](LICENSE). gekko-recomp and Starlet are GPL-3.0 too, and the
Zstandard decoder is BSD. Details are in [THIRD_PARTY.md](THIRD_PARTY.md). Code
translated from your disc stays the game's and isn't covered by this license.
