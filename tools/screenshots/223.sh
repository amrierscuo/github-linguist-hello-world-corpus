#!/usr/bin/env bash
# #223 GAML: GAMA 2025.06.4 (the recorded version; 2026.12.1 is the newest)
# Terms of the picture: GAMA Platform 2025.06.4, UMMISCO IRD/SU and partners, GPL-3.0; built on Eclipse.
set -euo pipefail
W="$RUNNER_TEMP/gama"; WS="$W/workspace"; mkdir -p "$W/app" "$WS/greeting/models"
SRC='examples/#223 GAML/hello.gaml'
cp "$SRC" "$WS/greeting/models/hello.gaml"; cmp "$SRC" "$WS/greeting/models/hello.gaml"
sudo apt-get update -qq; sudo apt-get install -y -qq tesseract-ocr libgtk-3-0t64 libwebkit2gtk-4.1-0
curl -fsSL --retry 3 -o "$W/gama.zip" https://github.com/gama-platform/gama/releases/download/2025.06.4/GAMA_2025.06.4_Linux_with_JDK.zip
echo "043a81de03a79e0a71055c20fc1a1d8d6d290045e8c7ea7162aa5e2be622834f  $W/gama.zip" | sha256sum -c -
unzip -q "$W/gama.zip" -d "$W/app"
BIN=$(find "$W/app" -maxdepth 3 -type f -name Gama | head -1); DIR=$(dirname "$BIN"); chmod +x "$BIN"; chmod -R u+x "$DIR/jdk" 2>/dev/null || true
# a minimal GAMA project, same natures as the projects shipped with GAMA
cat > "$WS/greeting/.project" <<'X'
<?xml version="1.0" encoding="UTF-8"?>
<projectDescription>
  <name>greeting</name><comment></comment><projects></projects>
  <buildSpec><buildCommand><name>org.eclipse.xtext.ui.shared.xtextBuilder</name><arguments></arguments></buildCommand></buildSpec>
  <natures><nature>org.eclipse.xtext.ui.shared.xtextNature</nature><nature>gama.ui.application.gamaNature</nature></natures>
</projectDescription>
X
# the two marker files that GAMA's own workspace dialog would create
touch "$WS/.gama_application_workspace"
LIB=$(find "$DIR/plugins" -maxdepth 2 -type d -path '*gama.library*' -name models | head -1)
[ -n "$LIB" ] && touch "$WS/.built_in_models_$(stat -c %Y "$LIB")000"
# the workspace can be given as VM arguments; the model and its experiment are given on the command line, as the GAMA manual describes.
# Without the two launcher lines the program itself reads that argument; with them the launcher looks for a running GAMA first
{ echo; echo "-Dpref_workspace_remember=true"; echo "-Dpref_workspace_path=$WS"; } >> "$DIR/Gama.ini"
sed -i '/^--launcher.defaultAction/d;/^openFile/d' "$DIR/Gama.ini"
# GAMA looks for 3D graphics when it starts, and Mesa's GLX ends the program on a virtual screen; the console view does not need 3D,
# so GAMA gets a virtual screen without GLX
export DISPLAY=:98
Xvfb :98 -noreset -screen 0 1280x800x24 -extension GLX >/dev/null 2>&1 & XPID=$!
for _ in $(seq 20); do xdpyinfo >/dev/null 2>&1 && break; sleep 0.5; done
( for n in $(seq -w 1 60); do sleep 6; timeout 10 import -window root -resize 50% "$OUT/debug/own$n.jpg" 2>/dev/null; done ) & WPID=$!
trap 'kill $WPID $XPID 2>/dev/null || true' EXIT
bigwin(){ for w in $(xdotool search --onlyvisible --name '.' 2>/dev/null); do eval "$(xdotool getwindowgeometry --shell "$w")"; echo "$((WIDTH*HEIGHT)) $w"; done | sort -n | tail -1 | cut -d' ' -f2; }
# GAMA may ask once to update its models library and may stop after that, so it is started again when it has ended
start(){ (cd "$DIR" && exec env GDK_BACKEND=x11 GDK_GL=disable LIBGL_ALWAYS_SOFTWARE=1 GDK_DPI_SCALE=1.3 ./Gama "$WS/greeting/models/hello.gaml#greeting" >> "$W/gama.log" 2>&1) & GPID=$!; echo "start $(date -u +%T), process $GPID"; }
report(){ echo '== end of the program log'; tail -n 60 "$W/gama.log"; echo '== workspace log'; tail -n 60 "$WS/.metadata/.log" 2>/dev/null; echo '== end of the crash report'; for f in "$DIR"/hs_err*; do [ ! -f "$f" ] || sed -n '1,60p' "$f"; done; echo '== other logs'; find "$DIR" "$WS" -name '*.log' -size +0 -mmin -10 2>/dev/null; find "$DIR/configuration" -maxdepth 1 -name '*.log' -exec tail -n 40 {} +; ls "$DIR"/hs_err* 2>/dev/null; }
start; starts=1; ok=""
for i in $(seq 90); do
  sleep 3
  if ! kill -0 "$GPID" 2>/dev/null; then
    code=0; wait "$GPID" || code=$?; echo "GAMA ended with $code after round $i"
    [ "$starts" -lt 4 ] || break
    starts=$((starts+1)); start; continue
  fi
  # accept the proposed workspace, or answer Yes to updating the models library, if GAMA asks
  # (the main window has the word workspace in its title too, but it is wider)
  D=""
  for w in $(xdotool search --onlyvisible --name 'Workspace|Different version' 2>/dev/null || true); do
    WIDTH=0; eval "$(xdotool getwindowgeometry --shell "$w" 2>/dev/null || true)"; if [ "$WIDTH" -gt 0 ] && [ "$WIDTH" -lt 900 ]; then D=$w; fi
  done
  if [ -n "$D" ]; then echo "question in round $i: $(xdotool getwindowname "$D" || true)"; xdotool windowfocus "$D" key Return || true; continue; fi
  ID=$(bigwin || true); [ -n "$ID" ] || continue
  WIDTH=0; HEIGHT=0; eval "$(xdotool getwindowgeometry --shell "$ID" 2>/dev/null || true)"; [ "$WIDTH" -ge 700 ] || continue
  xdotool windowmove "$ID" 0 0 windowsize "$ID" 1000 640 || true; sleep 2
  import -window "$ID" "$W/try.png" || continue
  convert "$W/try.png" -resize 250% "$W/big.png"
  tesseract "$W/big.png" "$W/ocr" --psm 11 >/dev/null 2>&1 || true
  if grep -q 'Hello, World' "$W/ocr.txt"; then ok=1; break; fi
  echo "round $i: ${WIDTH}x$HEIGHT, $(grep -c . "$W/ocr.txt" || true) lines read"
done
if [ -z "$ok" ]; then report; [ ! -s "$W/try.png" ] || cp "$W/try.png" "$OUT/debug/try.png"; exit 1; fi
sleep 3; import -window "$ID" "$OUT/223.png"
{ echo "GAMA 2025.06.4 Linux with JDK"; echo "sample: $(sha256sum < "$SRC" | cut -d' ' -f1)"; echo "zip: $(sha256sum < "$W/gama.zip" | cut -d' ' -f1)"; } > "$OUT/223.txt"
pkill -f "$DIR/" 2>/dev/null || true
