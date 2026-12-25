#!/usr/bin/env bash
# #506 OpenSCAD: OpenSCAD 2021.01, Ubuntu package 2021.01-6build4 (the version in the evidence file)
# Terms of the picture: Our 3D text, rendered by OpenSCAD 2021.01 (GPL-2.0-or-later) with its Nature colour scheme.
set -euo pipefail
ROOT="$PWD"
SAMPLE="$ROOT/examples/#506 OpenSCAD/hello.scad"
W="$(mktemp -d)"
sudo apt-get update -qq
sudo apt-get install -y -qq openscad fonts-liberation libgl1-mesa-dri
cp -- "$SAMPLE" "$W/hello.scad"
cd "$W"
export LIBGL_ALWAYS_SOFTWARE=1
timeout 120 openscad -o big.png --imgsize=2400,1200 --camera=0,0,0,50,0,20,200 --autocenter --viewall --projection=p --colorscheme=Nature hello.scad
test -s big.png
# trim the empty margin, then reduce to half size for smooth edges
convert big.png -trim +repage -bordercolor '#fafafa' -border 120 -resize 50% -strip "$OUT/506.png"
test "$(identify -format '%k' "$OUT/506.png")" -gt 10
openscad --version > ver.txt 2>&1 || true
{
  cat ver.txt
  echo "openscad package $(dpkg-query -W -f='${Version}' openscad)"
  echo "sample hello.scad sha256 $(sha256sum < "$SAMPLE" | cut -d' ' -f1)"
  echo "openscad deb sha256 $(apt-cache show openscad | awk '/^SHA256:/{h=$2} END{print h}')"
} > "$OUT/506.txt"
identify -format '%wx%h\n' "$OUT/506.png"
