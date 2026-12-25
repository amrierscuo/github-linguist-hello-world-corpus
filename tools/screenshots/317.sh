#!/usr/bin/env bash
# #317 Isabelle: Isabelle2025-1 (same version as the evidence file, which used a Nix package of it)
# Terms of the picture: Isabelle2025-1/jEdit, (c) 1986-2025 University of Cambridge, Technische Universität München and contributors, BSD-3-Clause. jEdit: GPL-2.0-or-later. Icons: Tango (public domain) and IntelliJ IDEA (Apache-2.0).
set -euo pipefail
S="$PWD/examples/#317 Isabelle/Hello.thy"
W=$(mktemp -d)
pick(){ local best= area=0 id WINDOW X Y WIDTH HEIGHT SCREEN
  for id in $(xdotool search --onlyvisible --name "$1" 2>/dev/null || true); do
    WIDTH=0; HEIGHT=0; eval "$(xdotool getwindowgeometry --shell "$id" 2>/dev/null || true)"
    if [ $((WIDTH*HEIGHT)) -gt "$area" ]; then area=$((WIDTH*HEIGHT)); best=$id; fi
  done; echo "$best"; }
waitwin(){ local id; for _ in $(seq 60); do id=$(pick "$1"); if [ -n "$id" ]; then echo "$id"; return 0; fi; sleep 1; done; echo "window not found: $1" >&2; return 1; }

sudo apt-get update -qq
sudo apt-get install -y -qq libxi6 libxtst6 libxrender1 libfontconfig1 >/dev/null
URL=https://isabelle.in.tum.de/website-Isabelle2025-1/dist/Isabelle2025-1_linux.tar.gz
curl -fsSL --retry 3 --max-time 480 -o "$W/isabelle.tar.gz" "$URL"
echo "d12036f17ddf20a315df066d949bc1c6af4c66423a19ebd5b9237382a278c505  $W/isabelle.tar.gz" | sha256sum -c -
tar -xzf "$W/isabelle.tar.gz" -C "$W"; rm "$W/isabelle.tar.gz"
export USER_HOME="$W/home"; mkdir -p "$USER_HOME" /tmp/hello
ISA="$W/Isabelle2025-1/bin/isabelle"
cp "$S" /tmp/hello/Hello.thy
# the release bundle is made with the HOL image, so this normally only checks it
timeout 420 "$ISA" build -b HOL

# jEdit's own window layout files, same form as Isabelle writes at first start:
# only the Output panel is open, and the window is smaller
JS=$("$ISA" getenv -b JEDIT_SETTINGS); mkdir -p "$JS/DockableWindowManager"
cat > "$JS/DockableWindowManager/perspective-view0.xml" <<'XML'
<DOCKING LEFT="" TOP="" RIGHT="" BOTTOM="isabelle-output" LEFT_POS="0" TOP_POS="0" RIGHT_POS="0" BOTTOM_POS="170" />
XML
cat > "$JS/perspective.xml" <<'XML'
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE PERSPECTIVE SYSTEM "perspective.dtd">
<PERSPECTIVE>
<VIEW PLAIN="FALSE">
<GEOMETRY X="0" Y="0" WIDTH="920" HEIGHT="640" EXT_STATE="0" />
</VIEW>
</PERSPECTIVE>
XML

export _JAVA_AWT_WM_NONREPARENTING=1
cd /tmp/hello
# +line:N is jEdit's documented way to place the caret; line 11 is "value greeting"
"$ISA" jedit -n -l HOL Hello.thy +line:11 >"$W/log" 2>&1 & P=$!
WIN=$(waitwin 'Hello\.thy')
sleep 50     # prover start and checking of the short theory
xdotool mousemove 1270 790; sleep 1
import -window "$WIN" "$OUT/317.png"
{ "$ISA" version; sha256sum Hello.thy; echo "d12036f17ddf20a315df066d949bc1c6af4c66423a19ebd5b9237382a278c505  Isabelle2025-1_linux.tar.gz"; echo "$URL"; } > "$OUT/317.txt"
kill "$P" 2>/dev/null || true
