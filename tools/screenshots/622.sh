#!/usr/bin/env bash
# #622 Rocq Prover: CoqIDE 8.18.0 (Ubuntu package 8.18.0+dfsg-1build2, same version as the evidence file)
# Terms of the picture: CoqIDE 8.18.0 (Coq, now the Rocq Prover), (c) INRIA, CNRS and contributors, LGPL-2.1. Tab icon and widget theme: GTK and Adwaita, GNOME Project (www.gnome.org), LGPL-3.0 or CC BY-SA 3.0.
set -euo pipefail
S="$PWD/examples/#622 Rocq Prover/hello.v"
W=$(mktemp -d)
pick(){ local best= area=0 id WINDOW X Y WIDTH HEIGHT SCREEN
  for id in $(xdotool search --onlyvisible --class "$1" 2>/dev/null || true); do
    WIDTH=0; HEIGHT=0; eval "$(xdotool getwindowgeometry --shell "$id" 2>/dev/null || true)"
    if [ $((WIDTH*HEIGHT)) -gt "$area" ]; then area=$((WIDTH*HEIGHT)); best=$id; fi
  done; [ "$area" -gt 40000 ] && echo "$best" || true; }
waitwin(){ local id; for _ in $(seq 60); do id=$(pick "$1"); if [ -n "$id" ]; then echo "$id"; return 0; fi; sleep 1; done; echo "window not found: $1" >&2; return 1; }

sudo apt-get update -qq
sudo apt-get install -y -qq coq coqide >/dev/null
cp "$S" "$W/hello.v"; cd "$W"
# CoqIDE's own preference file (same names as in Edit > Preferences)
export XDG_CONFIG_HOME="$W/config"; mkdir -p "$XDG_CONFIG_HOME/coq"
cat > "$XDG_CONFIG_HOME/coq/coqiderc" <<'RC'
show_toolbar = "false"
window_width = "1140"
window_height = "400"
text_font = "DejaVu Sans Mono 12"
RC

coqide hello.v >"$W/log" 2>&1 & P=$!
WIN=$(waitwin 'coqide')
xdotool windowmove "$WIN" 0 0; sleep 4
xdotool windowfocus "$WIN" 2>/dev/null || true; sleep 1
xdotool key ctrl+End; sleep 12      # Navigation > Run to end
xdotool key ctrl+Up; sleep 3        # one command back ...
xdotool key ctrl+Down; sleep 4      # ... and forward: Messages now holds only the Compute result
xdotool mousemove 1270 790; sleep 1
import -window "$WIN" "$OUT/622.png"
{ coqc --version; dpkg-query -W coqide coq; sha256sum hello.v; sha256sum /var/cache/apt/archives/coqide_*.deb 2>/dev/null || true; } > "$OUT/622.txt"
kill "$P" 2>/dev/null || true
