#!/usr/bin/env bash
# #667 Slint: slint-viewer 1.19.0 (same release as the recorded slint-ui 1.19.0)
# Terms of the picture: Drawn by Slint 1.19.0 (SixtyFPS GmbH, used under GPL-3.0)
set -euo pipefail
S="$PWD/examples/#667 Slint/hello.slint"
U=https://github.com/slint-ui/slint/releases/download/v1.19.0/slint-viewer-linux.tar.gz
H=1ca32aeb95667d2ab22fd6e1e25e70793c0c0d9f16ba900cf6cb6619f9bc20db
W=$(mktemp -d); mkdir -p "$OUT" "$W/x"
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends libx11-xcb1 libxcb1 libxkbcommon0 libinput10 libgbm1 libfontconfig1 >/dev/null
curl -fsSL -o "$W/v.tgz" "$U"
echo "$H  $W/v.tgz" | sha256sum -c -
tar -xzf "$W/v.tgz" -C "$W/x"
V=$(find "$W/x" -type f -name slint-viewer -print -quit)
[ -n "$V" ]; chmod +x "$V"
# Documented option: render the component to an image and exit, no window needed. Scale 2 gives 600 x 200 sharp pixels.
SLINT_SCALE_FACTOR=2 timeout 60 "$V" --screenshot "$OUT/667.png" "$S"
identify "$OUT/667.png"
{ "$V" --version
  echo "sample sha256: $(sha256sum < "$S" | cut -d' ' -f1)"
  echo "download $U sha256: $H"; } > "$OUT/667.txt"
test -s "$OUT/667.png"
