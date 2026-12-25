#!/usr/bin/env bash
# #463 Nearley: nearley 2.20.1, railroad-diagrams 1.0.0
# Terms of the picture: Grammar of this project, drawn by nearley-railroad 2.20.1 (MIT License) with railroad-diagrams (CC0).
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#463 Nearley"
cp "$S/hello.ne" "$W/"; cd "$W"
npm init -y > /dev/null
timeout 120 npm install --ignore-scripts --no-audit --no-fund --loglevel=error nearley@2.20.1 railroad-diagrams@1.0.0
timeout 60 npx --no-install nearley-railroad hello.ne -o hello.html
grep -q 'class="railroad-diagram"' hello.html
node "$SHOT" "file://$W/hello.html" "$OUT/463.png" 560 260 3 14 "svg.railroad-diagram" "svg.railroad-diagram"
{ echo "nearley-railroad $(npx --no-install nearley-railroad --version)"; sha256sum hello.ne
  node -e 'const p=require("./package-lock.json").packages; for (const n of ["nearley","railroad-diagrams"]) console.log(n, p["node_modules/"+n].version, p["node_modules/"+n].integrity)'; } > "$OUT/463.txt"
identify "$OUT/463.png"
