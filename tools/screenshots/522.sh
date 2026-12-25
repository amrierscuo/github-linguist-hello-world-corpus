#!/usr/bin/env bash
# #522 POV-Ray SDL: POV-Ray 3.7.0.10, Ubuntu package 1:3.7.0.10-3build4 (the version in the evidence file)
# Terms of the picture: Our own scene, ray-traced by POV-Ray 3.7.0.10. The same file writes "Hello, World!" to the text stream; it is not part of the image.
set -euo pipefail
ROOT="$PWD"
SAMPLE="$ROOT/examples/#522 POV-Ray SDL/hello.pov"
W="$(mktemp -d)"
sudo apt-get update -qq
sudo apt-get install -y -qq povray
cp -- "$SAMPLE" "$W/hello.pov"
cd "$W"
# same command as the recorded test, with a larger size and anti-aliasing
timeout 120 povray +Ihello.pov +Ohello.png +W800 +H600 +A0.1 -D +FN > render.log 2>&1
test -s hello.png
# the greeting must really come out of the same run
grep -q 'Hello, World!' render.log
convert hello.png -strip "$OUT/522.png"
test "$(identify -format '%k' "$OUT/522.png")" -gt 100
povray --version > ver.txt 2>&1 || true
{
  grep '^POV-Ray 3' ver.txt | sed -n '1p'
  echo "povray package $(dpkg-query -W -f='${Version}' povray)"
  echo 'text stream of this render contains: Hello, World!'
  echo "sample hello.pov sha256 $(sha256sum < "$SAMPLE" | cut -d' ' -f1)"
  echo "povray deb sha256 $(apt-cache show povray | awk '/^SHA256:/{h=$2} END{print h}')"
} > "$OUT/522.txt"
