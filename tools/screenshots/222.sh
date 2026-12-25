#!/usr/bin/env bash
# #222 G-code: Marlin 2.1.3 with MarlinSimUI v26.11.21 and the official Simulator example configuration (the evidence used Klipper 0.13.0)
# Terms of the picture: Status screen of Marlin Firmware 2.1.3, (c) MarlinFirmware and contributors, GPL-3.0-or-later, drawn in MarlinSimUI (GPL-2.0-or-later). No real printer.
set -euo pipefail
W="$RUNNER_TEMP/marlin"; mkdir -p "$W/fw" "$W/conf" "$W/run"
SRC="$PWD/examples/#222 G-code/hello.gcode"
sudo apt-get update -qq
# the packages named by Marlin's own CI for the Linux simulator, plus software OpenGL
sudo apt-get install -y -qq build-essential libsdl2-dev libsdl2-net-dev libglm-dev libgl-dev libgl1-mesa-dri python3-venv
python3 -m venv "$W/venv"; "$W/venv/bin/pip" -q install platformio
export PATH="$W/venv/bin:$PATH"
curl -fsSL --retry 3 -o "$W/fw.tgz" https://codeload.github.com/MarlinFirmware/Marlin/tar.gz/refs/tags/2.1.3
curl -fsSL --retry 3 -o "$W/conf.tgz" https://codeload.github.com/MarlinFirmware/Configurations/tar.gz/refs/tags/2.1.3
tar -xzf "$W/fw.tgz" -C "$W/fw" --strip-components=1
tar -xzf "$W/conf.tgz" -C "$W/conf" --strip-components=1
cp "$W/conf/config/examples/Simulator/"*.h "$W/fw/Marlin/"
# the only change to the example configuration: enable its commented-out raw TCP serial port
sed -i 's|^//#define SERIAL_PORT_2 3|#define SERIAL_PORT_2 3|' "$W/fw/Marlin/Configuration.h"
grep -q '^#define SERIAL_PORT_2 3' "$W/fw/Marlin/Configuration.h"
(cd "$W/fw" && pio run -e simulator_linux_debug > "$W/build.log" 2>&1) || { tail -60 "$W/build.log"; exit 1; }
BIN=$(find "$W/fw/.pio/build/simulator_linux_debug" -type f -name MarlinSimulator | head -1); test -x "$BIN"
(cd "$W/run" && exec env LIBGL_ALWAYS_SOFTWARE=1 "$BIN" --agent-port 8100 --no-audio > "$W/sim.log" 2>&1) & SIM=$!
trap 'kill -9 $SIM 2>/dev/null || true' EXIT   # the simulator stays open when asked to quit
A=http://127.0.0.1:8100
up=""; for i in $(seq 60); do curl -fs -m 5 "$A/ping" >/dev/null && { up=1; break; }; sleep 1; done; [ -n "$up" ]
sleep 12   # let the boot screen (3 s of simulated time) go away
# send the unchanged file, byte for byte, to the simulated serial port
exec 3<>/dev/tcp/127.0.0.1/8099; cat "$SRC" >&3; sleep 3; exec 3>&-
for i in $(seq 20); do curl -fs -m 5 "$A/idle" | grep -Eq '"idle": *true' && break; sleep 1; done
sleep 2
curl -fs -m 10 -X POST "$A/screenshot" -d "{\"path\":\"$W/lcd.png\"}"
test -s "$W/lcd.png"
# 128 x 64 pixels enlarged five times without smoothing
convert "$W/lcd.png" -filter point -resize 500% "$OUT/222.png"
{ echo "Marlin 2.1.3, MarlinSimUI v26.11.21, PlatformIO $(pio --version)"; echo "sample: $(sha256sum < "$SRC" | cut -d' ' -f1)"; echo "Marlin archive: $(sha256sum < "$W/fw.tgz" | cut -d' ' -f1)"; echo "Configurations archive: $(sha256sum < "$W/conf.tgz" | cut -d' ' -f1)"; echo "config change: SERIAL_PORT_2 3 enabled"; identify "$W/lcd.png" | sed 's#.*/##'; } > "$OUT/222.txt"
