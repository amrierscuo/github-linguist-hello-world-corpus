#!/usr/bin/env bash
# #207 Faust: Faust 2.70.3, Ubuntu package 2.70.3+ds-1.1build2 (recorded version)
# Terms of the picture: Block diagram made by the Faust 2.70.3 compiler (GRAME, GPL-2.0-or-later)
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#207 Faust"
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends faust librsvg2-bin fonts-liberation
cp "$S/hello.dsp" "$W/"
cd "$W"
timeout 60 faust -svg -o hello.cpp hello.dsp
test -s hello-svg/process.svg
rsvg-convert --zoom 3 --background-color white -o diagram.png hello-svg/process.svg
convert diagram.png -trim +repage -bordercolor white -border 20 -strip "$OUT/207.png"
{ echo "tool: $(faust --version | sed -n 1p)"; dpkg-query -W faust; sha256sum hello.dsp; } > "$OUT/207.txt"
identify "$OUT/207.png"
