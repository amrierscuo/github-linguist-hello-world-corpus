#!/usr/bin/env bash
# #153 D2: D2 0.9.0, official Linux amd64 release (recorded version)
# Terms of the picture: Diagram drawn by D2 0.9.0 (MPL-2.0)
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#153 D2"
curl -fsSL --retry 3 --max-time 120 -o "$W/d2-v0.9.0-linux-amd64.tar.gz" https://github.com/d2lang/d2/releases/download/v0.9.0/d2-v0.9.0-linux-amd64.tar.gz
echo "5669ddc46b99e942cc96078f4a4e36d5e62103348f4c05179ede27802fdd87a9  $W/d2-v0.9.0-linux-amd64.tar.gz" | sha256sum -c -
tar -xzf "$W/d2-v0.9.0-linux-amd64.tar.gz" -C "$W"
D2="$W/d2-v0.9.0/bin/d2"
cp "$S/hello.d2" "$W/"
cd "$W"
# the recorded command first, then D2's own PNG export (built in since 0.9.0, no browser)
timeout 60 "$D2" hello.d2 hello.svg
grep -F 'Hello, World!' hello.svg > /dev/null
timeout 60 "$D2" --pad 20 --scale 4 hello.d2 hello.png
cp hello.png "$OUT/153.png"
{ echo "tool: D2 $("$D2" --version)"; sha256sum hello.d2 d2-v0.9.0-linux-amd64.tar.gz; } > "$OUT/153.txt"
identify "$OUT/153.png"
