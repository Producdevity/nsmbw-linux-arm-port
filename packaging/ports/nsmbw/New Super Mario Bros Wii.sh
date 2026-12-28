#!/bin/bash

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

GAMEDIR="/$directory/ports/nsmbw"
cd "$GAMEDIR"
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1
echo "Package: $(cat VERSION 2> /dev/null || echo unknown)"
echo "Device: $DEVICE_NAME ($DEVICE_CPU, ${DEVICE_RAM} GB), $CFW_NAME $CFW_VERSION, PortMaster $PM_VERSION, kernel $(uname -r)"

disc=""
for f in gamefiles/*; do
  case "${f,,}" in
    *.rvz | *.wia)
      disc="$f"
      break
      ;;
  esac
done
if [ -z "$disc" ]; then
  echo "No disc image in $GAMEDIR/gamefiles."
  pm_message "Copy your New Super Mario Bros. Wii disc image (USA, SMNE01) as .rvz or .wia into nsmbw/gamefiles."
  sleep 5
  pm_finish
  exit 1
fi
echo "Disc: $disc"

# AmberELEC's GO-Super Gamepad mapping leaves FN unmapped; SDL uses the last mapping given.
if [ "$CFW_NAME" = AmberELEC ] && grep ',GO-Super Gamepad,' <<< "$sdl_controllerconfig" | grep -qv 'rightstick:'; then
  pm_pad=$(grep -m1 ',GO-Super Gamepad,' "$controlfolder/gamecontrollerdb.txt")
  [ -n "$pm_pad" ] && sdl_controllerconfig="$sdl_controllerconfig"$'\n'"$pm_pad"
fi

# KNULLI's PipeWire runs in 10.7 ms steps: requests up to 33 ms apart emptied SDL's two 16 ms buffers.
if [ "$CFW_NAME" = knulli ]; then
  export PIPEWIRE_ALSA='{ alsa.buffer-bytes = 6144 alsa.period-bytes = 2048 }'
fi
# muOS keeps up with 8 ms sound steps; its default of 16 ms delays the sound more.
if [ "$CFW_NAME" = muOS ]; then
  export PIPEWIRE_ALSA='{ alsa.buffer-bytes = 2048 alsa.period-bytes = 1024 }'
fi

export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
$ESUDO chmod +x "$GAMEDIR/nsmbw.${DEVICE_ARCH}"
mkdir -p saves cache

export HOTKEY="${HOTKEY:-back}"
$GPTOKEYB "nsmbw.${DEVICE_ARCH}" &
pm_platform_helper "$GAMEDIR/nsmbw.${DEVICE_ARCH}"
./nsmbw.${DEVICE_ARCH} "$disc" saves cache
status=$?

if [ "$status" -gt 128 ] && [ "$status" -ne 143 ]; then
  echo "The game was stopped by signal $((status - 128))."
  dmesg 2> /dev/null | grep -i -A2 "nsmbw" | tail -n 12
fi

pm_finish
