#!/usr/bin/env bash
# #555 Processing: Processing 4.5.7 (revision 1435, same archive and SHA-256 as the evidence file)
# Terms of the picture: Processing 4.5.7 editor (PDE), (c) The Processing Foundation, Ben Fry and Casey Reas, MIT, GPL-2.0-only
set -eo pipefail
SRC="$PWD/examples/#555 Processing/Hello/Hello.pde"
W="$(mktemp -d)"; mkdir -p "$W/Hello" "$W/config/processing"; cp "$SRC" "$W/Hello/Hello.pde"; cd "$W"
echo "506b773351e769384409c35dae9f25df4e8188976e35b9215b729c0df7203111  Hello/Hello.pde" | sha256sum -c -
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends openbox libxtst6 libxi6 libxrender1 libgl1 libgl1-mesa-dri libgtk-3-0t64 libasound2t64 >/dev/null
curl -fsSL --retry 3 --max-time 240 -o processing.zip https://github.com/processing/processing4/releases/download/processing-1435-4.5.7/processing-4.5.7-linux-x64-portable.zip
echo "b3f04e18f5b3012662663c49558bf05504fcfb7fc73db7e6f558196c00fe92e0  processing.zip" | sha256sum -c -
unzip -q processing.zip
PDE="$W/Processing/bin/Processing"
[ -x "$PDE" ] || { echo 'unexpected archive layout'; ls; exit 1; }
VER="$("$PDE" --version 2>/dev/null | tail -n1)"
cat > config/processing/preferences.txt <<'EOF'
welcome.four.show=false
welcome.four.seen=true
update.check=false
editor.window.width.default=560
editor.window.height.default=480
editor.zoom.auto=false
editor.zoom=100%
editor.font.size=16
console.font.size=16
editor.caret.blink=false
EOF
# small window manager only for keyboard focus; the picture takes the client window, without its title bar
openbox >/dev/null 2>&1 & WM=$!
XDG_CONFIG_HOME="$W/config" SKIKO_RENDER_API=SOFTWARE LIBGL_ALWAYS_SOFTWARE=1 "$PDE" "$W/Hello/Hello.pde" > run.log 2>&1 &
PID=$!; trap 'kill $PID $WM 2>/dev/null || true' EXIT
ID=""
for i in $(seq 1 60); do   # the title of the editor is the sketch name only
  ID="$(xdotool search --onlyvisible --name '^Hello$' 2>/dev/null | head -n1 || true)"
  [ -n "$ID" ] && break; sleep 1
done
[ -n "$ID" ] || { echo 'editor window not found'; tail -n 20 run.log; exit 1; }
sleep 8
# waits until two pictures of the window, taken 3 seconds apart, are equal and not of one colour
still() { local a= b=; for _ in $(seq 25); do import -window "$1" still.png; b=$(convert still.png rgb:- | sha256sum); if [ "$a" = "$b" ] && [ "$(identify -format %k still.png)" -gt 20 ]; then return 0; fi; a=$b; sleep 3; done; echo 'the window keeps changing'; return 1; }
xdotool windowactivate "$ID" 2>/dev/null || true; sleep 1
# the first layout cuts the last row; a new size makes the editor lay its rows out again
xdotool windowsize "$ID" 640 600; sleep 3; xwininfo -id "$ID" | grep -E 'Width|Height'
# The sketch prints to the console of the editor. Run button: gutter 45 + half of the 36 px button; 56 px toolbar under the menu bar
xdotool mousemove --window "$ID" 63 54 click 1
sleep 20; still "$ID"
sleep 3; xdotool mousemove 5 5; xdotool windowraise "$ID"; sleep 1
import -window "$ID" +repage "$OUT/555.png"
[ "$(identify -format '%k' "$OUT/555.png")" -gt 20 ] || { echo 'picture looks blank'; exit 1; }
echo "506b773351e769384409c35dae9f25df4e8188976e35b9215b729c0df7203111  Hello/Hello.pde" | sha256sum -c -
{ echo "$VER"; sha256sum Hello/Hello.pde processing.zip; } > "$OUT/555.txt"
