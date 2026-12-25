#!/usr/bin/env bash
# #607 Red: Red 0.6.6 stable, red-view-066 for Linux (interpreter, View and GUI console; the evidence used the text console of the same version)
# Terms of the picture: Red 0.6.6 graphical console, Copyright Red Foundation, BSL-1.0 / BSD-3-Clause
set -euo pipefail
N=607; F="examples/#607 Red/hello.red"; mkdir -p "$OUT"; T=$(mktemp -d); chmod 755 "$T"
cp "$F" "$T/hello.red"; cmp "$F" "$T/hello.red"
curl -fsSL --retry 3 -o "$T/red-view-066" https://static.red-lang.org/dl/linux/red-view-066
(cd "$T" && echo '3d0ecbf42105ab81a987689d1f9c25a43975f310cbbd76935ef5fc67a2dd4587  red-view-066' | sha256sum -c -)
chmod 755 "$T/red-view-066"
bigwin() { (xdotool search --onlyvisible "$1" "$2" 2>/dev/null || true) | while read -r w; do
  g=$(xdotool getwindowgeometry --shell "$w" 2>/dev/null) || continue
  echo "$(( $(sed -n 's/^WIDTH=//p' <<<"$g") * $(sed -n 's/^HEIGHT=//p' <<<"$g") )) $w"; done | sort -n | tail -n 1 | cut -d' ' -f2; }
waitwin() { local w; for _ in $(seq 60); do w=$(bigwin "$@"); if [ -n "$w" ]; then echo "$w"; return 0; fi; sleep 1; done; echo 'window not found' >&2; return 1; }
sudo apt-get update -qq
sudo apt-get install -y --no-install-recommends x11-xserver-utils >/dev/null
xhost +local: >/dev/null 2>&1 || true
docker run -d --name red607 --ipc=host -e DISPLAY=:99 -e HOME=/tmp -e LANG=C.UTF-8 \
  -v /tmp/.X11-unix:/tmp/.X11-unix -v "$T":/w -w /w ubuntu:24.04 sleep 600 >/dev/null
trap 'docker rm -f red607 >/dev/null 2>&1 || true' EXIT
docker exec red607 sh -c 'dpkg --add-architecture i386 && apt-get update -qq && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends libc6:i386 libgtk-3-0t64:i386 libcurl4t64:i386 fontconfig fonts-dejavu-core >/dev/null'
docker exec -d red607 sh -c 'timeout 200 ./red-view-066 hello.red > /w/run.log 2>&1'
W=$(waitwin --name 'Red Console') || { tail -n 20 "$T/run.log" || true; exit 1; }
sleep 2
xdotool windowsize "$W" 420 300
xdotool windowfocus "$W" 2>/dev/null || true
xdotool mousemove --window "$W" 200 150; xdotool keydown ctrl
for _ in 1 2 3 4 5; do xdotool click 4; sleep 0.3; done
xdotool keyup ctrl; sleep 2
import -window "$W" "$OUT/$N.png"; mogrify -strip "$OUT/$N.png"
{ echo 'Red 0.6.6 (red-view-066, version from the official file name)'; (cd "$T" && sha256sum red-view-066)
  echo "sample sha256 $(sha256sum < "$F" | cut -d' ' -f1)"
  echo 'other downloads: Ubuntu 24.04 packages, verified by apt signatures'; } > "$OUT/$N.txt"
