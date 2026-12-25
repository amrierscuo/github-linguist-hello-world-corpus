#!/usr/bin/env bash
# #688 SuperCollider: SuperCollider 3.13.0, Ubuntu package 1:3.13.0+repack-1ubuntu3 (same version as the recorded test)
# Terms of the picture: SuperCollider IDE 3.13.0, SuperCollider developers, GPL-3.0
set -euo pipefail
S="$PWD/examples/#688 SuperCollider/hello.scd"
mkdir -p "$OUT"; W=/tmp/sc; rm -rf "$W"; mkdir -p "$W/home/.config/SuperCollider" "$W/run"; chmod 700 "$W/run"
P=; WM=
trap 'kill $P $WM 2>/dev/null || true' EXIT
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends supercollider-ide supercollider-language openbox tesseract-ocr tesseract-ocr-eng >/dev/null
cp "$S" "$W/hello.scd"
cat > "$W/home/.config/SuperCollider/sc_ide_conf.yaml" <<'EOF'
IDE:
  editor:
    font:
      size: 13
  shortcuts:
    ide-docklet-help: Ctrl+Alt+H
EOF
sc() { env -u XDG_CONFIG_HOME -u XDG_DATA_HOME HOME="$W/home" XDG_RUNTIME_DIR="$W/run" QTWEBENGINE_DISABLE_SANDBOX=1 LIBGL_ALWAYS_SOFTWARE=1 "$@"; }
openbox >/dev/null 2>&1 & WM=$!   # only for keyboard focus; the client window is photographed without title bar
sc scide "$W/hello.scd" >"$W/ide.log" 2>&1 & P=$!
biggest() { local best= max=0 id; for id in $(xdotool search --onlyvisible --name 'SuperCollider' 2>/dev/null || true); do WIDTH=0; HEIGHT=0; eval "$(xdotool getwindowgeometry --shell "$id" 2>/dev/null || true)"; if [ $((WIDTH*HEIGHT)) -gt $max ]; then max=$((WIDTH*HEIGHT)); best=$id; fi; done; echo "$best"; }
ID=; for i in $(seq 1 60); do ID=$(biggest); [ -n "$ID" ] && break; sleep 1; done
[ -n "$ID" ] || { echo 'No IDE window'; tail -n 30 "$W/ide.log"; exit 1; }
sleep 3
focus() { xdotool windowactivate "$ID" 2>/dev/null || xdotool windowfocus "$ID" 2>/dev/null || true; sleep 1; }
xdotool windowmove "$ID" 0 0; xdotool windowsize "$ID" 900 480; sleep 1
focus; xdotool mousemove --window "$ID" 200 220 click 1; sleep 1
xdotool key --clearmodifiers ctrl+alt+h; sleep 2
sees() { import -window "$ID" -resize 200% "$W/f.png" && tesseract "$W/f.png" - --psm 11 > "$W/ocr.txt" 2>/dev/null && grep -Eqi "$1" "$W/ocr.txt"; }
ok=; end=$((SECONDS+60)); while [ $SECONDS -lt $end ]; do if sees 'Welcome to SuperCollider'; then ok=1; break; fi; sleep 2; done
[ -n "$ok" ] || { echo 'The interpreter did not start in time'; exit 1; }
focus; xdotool mousemove --window "$ID" 200 220 click 1; sleep 1
xdotool key --clearmodifiers ctrl+a; sleep 0.5; xdotool key --clearmodifiers ctrl+Return
ok=; end=$((SECONDS+30)); while [ $SECONDS -lt $end ]; do if sees 'Interpreter has quit'; then ok=1; break; fi; sleep 1; done
[ -n "$ok" ] || { echo 'The program did not finish'; exit 1; }
xdotool key --clearmodifiers ctrl+Home; sleep 1
import -window "$ID" "$OUT/688.png"
convert "$OUT/688.png" -gravity East -crop 50%x100%+0+0 +repage -resize 200% "$W/post.png"
tesseract "$W/post.png" - --psm 11 > "$W/post.txt" 2>/dev/null || true
grep -Eqi 'Hello, *World' "$W/post.txt" || { rm -f "$OUT/688.png"; echo 'Greeting not read in the post window'; exit 1; }
{ sc env QT_QPA_PLATFORM=offscreen timeout 20 sclang -v 2>/dev/null || true
  dpkg-query -W supercollider-ide supercollider-language
  echo "sample sha256: $(sha256sum < "$S" | cut -d' ' -f1)"
  for p in supercollider-ide supercollider-language; do apt-cache show "$p=$(dpkg-query -W -f='${Version}' $p)" > "$W/a.txt"; echo "$p deb $(grep -m1 '^SHA256:' "$W/a.txt")"; done; } > "$OUT/688.txt"
test -s "$OUT/688.png"
