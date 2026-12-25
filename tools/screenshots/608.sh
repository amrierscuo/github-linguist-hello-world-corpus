#!/usr/bin/env bash
# #608 Redcode: pMARS 0.9.4 (Ubuntu package 0.9.4-1, the one recorded in the evidence)
# Terms of the picture: pMARS 0.9.4 by Albert Ma, Nándor Sieben, Stefan Strack, Mintardjo Wangsawidjaja and contributors, GPL-2.0-or-later.
set -euo pipefail
N=608; F="examples/#608 Redcode/hello.cw"; mkdir -p "$OUT"; T=$(mktemp -d)
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends pmars xfonts-base x11-xserver-utils >/dev/null
cp "$F" "$T/hello.cw"; cmp "$F" "$T/hello.cw"; cd "$T"
# The running display may not know the X fonts yet.
xset +fp /usr/share/fonts/X11/misc/ 2>/dev/null || true; xset fp rehash 2>/dev/null || true

bigwin() { (xdotool search --onlyvisible "$1" "$2" 2>/dev/null || true) | while read -r w; do
  g=$(xdotool getwindowgeometry --shell "$w" 2>/dev/null) || continue
  echo "$(( $(sed -n 's/^WIDTH=//p' <<<"$g") * $(sed -n 's/^HEIGHT=//p' <<<"$g") )) $w"; done | sort -n | tail -n 1 | cut -d' ' -f2; }
waitwin() { local w; for _ in $(seq 60); do w=$(bigwin "$@"); if [ -n "$w" ]; then echo "$w"; return 0; fi; sleep 1; done; echo 'window not found' >&2; return 1; }

# -e opens the built-in debugger inside the core display, so the window stays open.
# pMARS takes keys from its window only when its standard input is a terminal; script(1) gives it one.
script -qfec '/usr/games/pmars -e -b -fn 9x15bold -geometry 640x560+0+0 hello.cw' run.log </dev/null >/dev/null 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
W=$(waitwin --name pMARS)
sleep 1
xdotool windowfocus "$W" 2>/dev/null || true; sleep 1
xdotool type --delay 80 'step'; xdotool key Return; sleep 1
xdotool type --delay 80 'list 1,13'; xdotool key Return; sleep 2
xwininfo -id "$W" >/dev/null || { tail -n 20 run.log; exit 1; }
import -window "$W" "$OUT/$N.png"; mogrify -strip "$OUT/$N.png"
{ dpkg-query -W pmars
  echo "sample sha256 $(sha256sum < hello.cw | cut -d' ' -f1)"
  echo 'downloads: Ubuntu 24.04 packages, verified by apt signatures'; } > "$OUT/$N.txt"
