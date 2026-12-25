#!/usr/bin/env bash
# #384 LilyPond: GNU LilyPond 2.24.4
# Terms of the picture: Score of this project, engraved with GNU LilyPond 2.24.4.
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#384 LilyPond"
A=lilypond-2.24.4-linux-x86_64.tar.gz
curl -fsSL --retry 3 --max-time 240 -o "$W/$A" "https://gitlab.com/lilypond/lilypond/-/releases/v2.24.4/downloads/$A"
echo "53bc1df875ee56dabe56ae1f0b4550237e0c9acc837b60f0ef8c42fc35a68641  $W/$A" | sha256sum -c -
mkdir "$W/tool" "$W/run"
tar -xzf "$W/$A" -C "$W/tool"
LILY="$W/tool/lilypond-2.24.4/bin/lilypond"
cp "$S/hello.ly" "$W/run/"
cd "$W/run"
# documented options: -dcrop keeps only the music and headers, -dpaper-size only narrows the line so that title and staff sit together
timeout 180 "$LILY" --png -dcrop -dresolution=300 '-dpaper-size="a7"' -o hello hello.ly
test -s hello.cropped.png
convert hello.cropped.png -background white -alpha remove -bordercolor white -border 36 +repage "$OUT/384.png"
{ "$LILY" --version | sed -n 1p; sha256sum hello.ly; ( cd "$W" && sha256sum "$A" ); } > "$OUT/384.txt"
identify "$OUT/384.png"
