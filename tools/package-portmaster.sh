#!/bin/bash
# GC_RECOMP_VERSION names gc-recomp in VERSION when its source is not a git checkout.
# Usage: [PROGRAM_LIST=FILE] tools/package-portmaster.sh BUILD_DIR OUTPUT_DIR
set -euo pipefail

if [ $# -ne 2 ]; then
    echo "usage: [PROGRAM_LIST=FILE] $0 BUILD_DIR OUTPUT_DIR" >&2
    exit 2
fi
if [ -n "${PROGRAM_LIST:-}" ] && ! head -1 "$PROGRAM_LIST" | grep -qx '# starlet program list 1'; then
    echo "PROGRAM_LIST is not a Starlet program list: $PROGRAM_LIST" >&2
    exit 1
fi
root=$(cd "$(dirname "$0")/.." && pwd)
build=$(cd "$1" && pwd)
mkdir -p "$2"
out=$(cd "$2" && pwd)
[ -f "$build/nsmbw" ] || {
    echo "missing $build/nsmbw; build the nsmbw target" >&2
    exit 1
}
strip=$(sed -n 's/^CMAKE_STRIP:FILEPATH=//p' "$build/CMakeCache.txt")
recomp=$(sed -n 's/^GC_RECOMP_DIR:PATH=//p' "$build/CMakeCache.txt")
starlet=$(sed -n 's/^GC_STARLET_DIR:PATH=//p' "$build/CMakeCache.txt")
port="$out/nsmbw"
launcher="New Super Mario Bros Wii.sh"

rm -rf "$port" "$out/nsmbw.zip"
cp -R "$root/packaging/ports/nsmbw" "$port"
mkdir -p "$port/nsmbw/gamefiles" "$port/nsmbw/licenses"
"$strip" -o "$port/nsmbw/nsmbw.aarch64" "$build/nsmbw"
cp "$root/LICENSE" "$port/nsmbw/licenses/LICENSE.nsmbw.txt"
cp "$recomp/LICENSE" "$port/nsmbw/licenses/LICENSE.gc-recomp.txt"
cp "$starlet/LICENSE" "$port/nsmbw/licenses/LICENSE.starlet.txt"
cp "$starlet/third_party/zstd/LICENSE" "$port/nsmbw/licenses/LICENSE.zstd.txt"
cp "$recomp/third_party/sbc-port-overlay/LICENSE" "$port/nsmbw/licenses/LICENSE.sbc-port-overlay.txt"
cp "$recomp/third_party/sbc-port-overlay/vendor/spleen/LICENSE" "$port/nsmbw/licenses/LICENSE.spleen.txt"
[ -z "${PROGRAM_LIST:-}" ] || cp "$PROGRAM_LIST" "$port/nsmbw/programs.list"
echo "Place your disc image (.rvz or .wia) in this folder." > "$port/nsmbw/gamefiles/README.txt"
echo "nsmbw $(git -C "$root" describe --tags --always --dirty=+ 2> /dev/null || echo unknown), gc-recomp ${GC_RECOMP_VERSION:-$(git -C "$recomp" rev-parse --short HEAD)$(git -C "$recomp" diff --quiet HEAD || echo +)}" > "$port/nsmbw/VERSION"

stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
cp "$port/$launcher" "$stage/"
cp -R "$port/nsmbw" "$stage/nsmbw"
cp "$port/port.json" "$port/gameinfo.xml" "$stage/nsmbw/"
for image in screenshot.jpg cover.jpg; do
    [ -f "$port/$image" ] && cp "$port/$image" "$stage/nsmbw/" || echo "no $image: the package has no catalogue image" >&2
done
cp "$port/README.md" "$stage/nsmbw/nsmbw.md"
(cd "$stage" && COPYFILE_DISABLE=1 zip -qrX9 "$out/nsmbw.zip" "$launcher" nsmbw)
echo "$port"
echo "$out/nsmbw.zip"
