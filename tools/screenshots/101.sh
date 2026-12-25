#!/usr/bin/env bash
# #101 CWeb: CWEAVE and pdfTeX of TeX Live 2023 in Ubuntu 24.04 (texlive-binaries 2023.20230311.66589-9build3, texlive-extra-utils 2023.20240207-1)
# Terms of the picture: Typeset with CWEAVE (CWEB by Donald E. Knuth and Silvio Levy) and pdfTeX
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#101 CWeb"
sudo apt-get update -qq
# cweave and pdftex are in texlive-binaries, cwebmac.tex is in texlive-extra-utils
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends texlive-binaries texlive-base texlive-extra-utils
cp "$S/hello.w" "$W/"
cd "$W"
timeout 60 cweave hello.w
timeout 120 pdftex -interaction=nonstopmode -halt-on-error hello.tex
pdftotext -f 1 -l 1 hello.pdf - | grep -F 'Hello,'
pdftoppm -png -r 220 -f 1 -l 1 -singlefile hello.pdf page
convert page.png -trim +repage -bordercolor white -border 40 -strip "$OUT/101.png"
{ echo "tool: $(cweave --version | sed -n 1p)"; pdftex --version | sed -n 1p
  dpkg-query -W texlive-binaries texlive-extra-utils texlive-base; sha256sum hello.w; } > "$OUT/101.txt"
identify "$OUT/101.png"
