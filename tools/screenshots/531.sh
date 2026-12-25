#!/usr/bin/env bash
# #531 Pep8: Pep/8 8.3 graphical program, built from tag v8.3, commit 1fd697cebdeceb29ed3884a67deb247f10913f7b (the evidence used the terminal tools 8.1.0)
# Terms of the picture: Part of the window of Pep/8 8.3, (c) 2009 J. Stanley Warford, Pepperdine University, GPL-3.0-or-later.
set -euo pipefail
SRC="$PWD/examples/#531 Pep8/hello.pep"; W=/tmp/w; mkdir -p "$W" "$OUT" "$HOME/.config/fontconfig"
cp "$SRC" "$W/hello.pep"; cmp "$SRC" "$W/hello.pep"
sudo apt-get update -qq
sudo apt-get install -y --no-install-recommends build-essential qtbase5-dev qt5-qmake qtwebengine5-dev openbox >/dev/null
cd /tmp; git clone -q --depth 1 --branch v8.3 https://github.com/StanWarford/pep8.git pep8src
test "$(git -C pep8src rev-parse HEAD)" = 1fd697cebdeceb29ed3884a67deb247f10913f7b
mkdir pep8src/build; cd pep8src/build; export QT_SELECT=qt5
qmake ../pep8.pro CONFIG+=release >/dev/null; make -j4 >/tmp/pep8make.log 2>&1 || { tail -40 /tmp/pep8make.log; exit 1; }
test -x ./Pep8
cat > "$HOME/.config/fontconfig/fonts.conf" <<'X'
<?xml version="1.0"?><!DOCTYPE fontconfig SYSTEM "fonts.dtd"><fontconfig>
<alias binding="same"><family>Courier 8</family><prefer><family>DejaVu Sans Mono</family></prefer></alias>
<alias binding="same"><family>Verdana</family><prefer><family>DejaVu Sans</family></prefer></alias>
</fontconfig>
X
openbox >/dev/null 2>&1 & WM=$!   # only for keyboard focus; the client window is photographed without title bar
QTWEBENGINE_DISABLE_SANDBOX=1 QT_FONT_DPI=110 ./Pep8 >/tmp/pep8.log 2>&1 & PID=$!
trap 'kill $PID $WM 2>/dev/null || true' EXIT
waitwin() { local w= i; for i in $(seq 60); do w=$(xdotool search --onlyvisible --name "$1" 2>/dev/null | tail -1 || true); [ -n "$w" ] && { echo "$w"; return 0; }; sleep 1; done; echo "no window: $1" >&2; return 1; }
focus() { xdotool windowactivate "$1" 2>/dev/null || xdotool windowfocus "$1" 2>/dev/null || true; sleep 1; }
main=$(waitwin 'Pep/8')
xdotool windowmove "$main" 0 0 windowsize "$main" 900 560; sleep 2
focus "$main"; xdotool key ctrl+o
dlg=$(waitwin 'Open text file')
focus "$dlg"
xdotool type --delay 40 "$W/hello.pep"; xdotool key Return; sleep 2
focus "$main"; xdotool key ctrl+r; sleep 4
import -window "$main" "$W/shot.png"
convert "$W/shot.png" -crop 900x508+0+78 +repage "$OUT/531.png"   # the panes only, without menu and tool bar
{ echo "Pep/8 8.3, commit $(git -C /tmp/pep8src rev-parse HEAD)"; qmake -query QT_VERSION
  (cd "$(dirname "$SRC")"; sha256sum hello.pep); } > "$OUT/531.txt"
