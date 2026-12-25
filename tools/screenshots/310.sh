#!/usr/bin/env bash
# #310 ImageJ Macro: ImageJ 1.54g (same version as the evidence file)
# Terms of the picture: ImageJ 1.54g (Wayne Rasband, NIH), public domain
set -euo pipefail
S="$PWD/examples/#310 ImageJ Macro/hello.ijm"
W=$(mktemp -d)
pick(){ local best= area=0 id WINDOW X Y WIDTH HEIGHT SCREEN
  for id in $(xdotool search --onlyvisible --name "$1" 2>/dev/null || true); do
    WIDTH=0; HEIGHT=0; eval "$(xdotool getwindowgeometry --shell "$id" 2>/dev/null || true)"
    if [ $((WIDTH*HEIGHT)) -gt "$area" ]; then area=$((WIDTH*HEIGHT)); best=$id; fi
  done; echo "$best"; }
waitwin(){ local id; for _ in $(seq 60); do id=$(pick "$1"); if [ -n "$id" ]; then echo "$id"; return 0; fi; sleep 1; done; echo "window not found: $1" >&2; return 1; }

sudo apt-get update -qq
sudo apt-get install -y -qq libxi6 libxtst6 libxrender1 >/dev/null
URL=https://repo1.maven.org/maven2/net/imagej/ij/1.54g/ij-1.54g.jar
curl -fsSL --retry 3 -o "$W/ij.jar" "$URL"
echo "6c2c064528361b0f550369e4f9b39206a7632715  $W/ij.jar" | sha1sum -c -
JAVA="${JAVA_HOME_21_X64:+$JAVA_HOME_21_X64/bin/}java"
cp "$S" "$W/hello.ijm"; cd "$W"
export _JAVA_AWT_WM_NONREPARENTING=1
# -port0 = do not look for another running instance; -macro = run with the normal windows
"$JAVA" -Duser.home="$W" -jar ij.jar -port0 -macro "$W/hello.ijm" >"$W/log" 2>&1 & P=$!
MAIN=$(waitwin '^ImageJ$')
LOG=$(waitwin '^Log$')
sleep 3
# main window at the top, Log window directly below it with the same width
xdotool windowmove "$MAIN" 40 40; sleep 1
eval "$(xdotool getwindowgeometry --shell "$MAIN")"
MW=$WIDTH; MH=$HEIGHT; MX=$X; MY=$Y
xdotool windowsize "$LOG" "$MW" 190; sleep 1
xdotool windowmove "$LOG" "$MX" $((MY+MH)); sleep 2
import -window root -crop "${MW}x$((MH+190))+${MX}+${MY}" +repage "$OUT/310.png"
{ echo "ImageJ 1.54g (net.imagej:ij:1.54g)"; "$JAVA" -version 2>&1 | head -1; sha256sum "$W/hello.ijm" "$W/ij.jar" | sed "s|$W/||"; echo "$URL"; } > "$OUT/310.txt"
kill "$P" 2>/dev/null || true
