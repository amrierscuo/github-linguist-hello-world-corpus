#!/usr/bin/env bash
# #312 Inform 7: Inform 7 10.1.2 with its bundled Inform 6; Gargoyle 2023.1+dfsg-4build4 (Ubuntu)
# Terms of the picture: Story compiled with Inform 7 10.1.2 by Graham Nelson (Artistic License 2.0), shown in Gargoyle 2023.1 (Tor Andersson and contributors, GPL-3.0).
set -euo pipefail
W="$RUNNER_TEMP/i7"; mkdir -p "$W/deb" "$W/ext" "$W/tr" "$W/cfg"
SRC='examples/#312 Inform 7/hello.ni'
cp "$SRC" "$W/hello.ni"; cmp "$SRC" "$W/hello.ni"
sudo apt-get update -qq; sudo apt-get install -y -qq gargoyle-free fonts-sil-charis fonts-go
curl -fsSL --retry 3 -o "$W/i7.deb" https://github.com/ganelson/inform/releases/download/v10.1.2/inform7-ide_2.0.0-1_amd64.deb
# unpack only: the compilers are command-line programs, the IDE is not installed
dpkg-deb -x "$W/i7.deb" "$W/deb"
I7=$(find "$W/deb" -type f -name inform7 -path '*/inform7-ide/*' -not -path '*retrospective*' | head -1); I6=$(dirname "$I7")/inform6
INTERNAL=$(dirname "$(find "$W/deb" -type d -name Inter -path '*inform7-ide*' -not -path '*retrospective*' | head -1)")
test -x "$I7"; test -x "$I6"; test -d "$INTERNAL/Extensions"
cd "$W"
# the recorded commands
"$I7" -internal "$INTERNAL" -external "$W/ext" -transient "$W/tr" -no-index -no-problems -no-census-update -format=Inform6/16 -source hello.ni -o hello.inf
"$I6" -wSDv8 hello.inf hello.z8
cd - >/dev/null
# documented Gargoyle settings: a small window with large text
printf '%s\n' 'cols 46' 'rows 23' 'propsize 20' 'monosize 17' 'leading 28' 'baseline 21' 'wmarginx 16' 'wmarginy 12' 'theme light' > "$W/cfg/garglk.ini"
bigwin(){ for w in $(xdotool search --onlyvisible --name '.' 2>/dev/null); do eval "$(xdotool getwindowgeometry --shell "$w")"; echo "$((WIDTH*HEIGHT)) $w"; done | sort -n | tail -1 | cut -d' ' -f2; }
XDG_CONFIG_HOME="$W/cfg" QT_QPA_PLATFORM=xcb /usr/games/gargoyle-free "$W/hello.z8" > "$W/g.log" 2>&1 &
PID=$!
ID=""; for i in $(seq 60); do ID=$(bigwin || true); [ -n "$ID" ] && break; sleep 1; done; [ -n "$ID" ]
sleep 3
ID=$(bigwin); import -window "$ID" "$OUT/312.png"
{ "$I7" -version || true; "$I6" -h 2>&1 | head -1 || true; echo "gargoyle-free $(dpkg-query -W -f='${Version}' gargoyle-free)"; echo "sample: $(sha256sum < "$SRC" | cut -d' ' -f1)"; echo "inform7-ide deb: $(sha256sum < "$W/i7.deb" | cut -d' ' -f1)"; echo "hello.z8: $(sha256sum < "$W/hello.z8" | cut -d' ' -f1)"; } > "$OUT/312.txt"
kill "$PID" 2>/dev/null || true; pkill -x bocfel 2>/dev/null || true
