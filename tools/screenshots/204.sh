#!/usr/bin/env bash
# #204 Factor: Factor 0.102 (official Linux x86-64 archive, same SHA-256 as the evidence file)
# Terms of the picture: Factor 0.102 UI listener, (c) Slava Pestov and the Factor contributors, BSD 2-Clause License
set -eo pipefail
SRC="$PWD/examples/#204 Factor/hello.factor"
W="$(mktemp -d)"; cp "$SRC" "$W/hello.factor"; cd "$W"
echo "7f14e13bb98dcae21a64734005f023b90c6315d59d705db8e0a29b0c86968ff1  hello.factor" | sha256sum -c -
sudo apt-get update -qq
sudo apt-get install -y -qq libgtk-4-dev libepoxy-dev libpango1.0-dev libgl1-mesa-dri libegl-mesa0 libglx-mesa0 >/dev/null
curl -fsSL --retry 3 --max-time 180 -o factor.tar.gz https://downloads.factorcode.org/releases/0.102/factor-linux-x86-64-0.102.tar.gz
echo "567239b0b5fe4222d26bb871ad4c6b6f00f7dc885e149191d4fef7197e280551  factor.tar.gz" | sha256sum -c -
tar -xzf factor.tar.gz
export LIBGL_ALWAYS_SOFTWARE=1 GDK_BACKEND=x11

# Opens the normal UI listener, uses its own words for window size and font, clears the random tip,
# then enters the line  "hello.factor" run-file  in the listener.
CODE='USING: calendar threads ui.tools.common ui.tools.listener ; listener-gadget { 560 260 } set-tool-dim [ 5 seconds sleep "monospace" 22 set-listener-font get-listener clear-output 1 seconds sleep "\"hello.factor\" run-file" eval-listener ] "demo" spawn drop listener-window'
./factor/factor -no-user-init "-e=$CODE" > run.log 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
ID=""
for i in $(seq 1 60); do
  ID="$(xdotool search --onlyvisible --name '^Listener$' 2>/dev/null | head -n1 || true)"
  [ -n "$ID" ] && break; sleep 1
done
[ -n "$ID" ] || { echo 'listener window not found'; tail -n 20 run.log; exit 1; }
sleep 12
import -window "$ID" +repage shot.png
convert shot.png -crop 560x258+0+0 +repage "$OUT/204.png"   # without the empty strip at the bottom
[ "$(identify -format '%k' "$OUT/204.png")" -gt 20 ] || { echo 'picture looks blank'; tail -n 20 run.log; exit 1; }
{ ./factor/factor -version; sha256sum hello.factor factor.tar.gz; } > "$OUT/204.txt"
