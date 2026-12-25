#!/usr/bin/env bash
# #708 Tape: vhs v0.12.1 (24fa225), the version in the evidence file; Ubuntu ttyd 1.7.4-1build2 and ffmpeg 7:6.1.1-3ubuntu5
# Terms of the picture: The GIF our tape asks for, recorded by VHS 0.12.1 (MIT).
set -euo pipefail
ROOT="$PWD"
SAMPLE="$ROOT/examples/#708 Tape/hello.tape"
W="$(mktemp -d)"
sudo apt-get update -qq
sudo apt-get install -y -qq ttyd ffmpeg fonts-dejavu-core
curl -fsSL --max-time 120 -o "$W/vhs.tar.gz" https://github.com/charmbracelet/vhs/releases/download/v0.12.1/vhs_0.12.1_Linux_x86_64.tar.gz
echo "eb33787a5b1cebf91fe0b18bd231e2d71d36c1ff4babd99ddac1a6ab411efd10  $W/vhs.tar.gz" | sha256sum -c -
mkdir "$W/tool" "$W/run"
tar -xzf "$W/vhs.tar.gz" -C "$W/tool"
VHS="$W/tool/vhs_0.12.1_Linux_x86_64/vhs"
test -x "$VHS"
cp -- "$SAMPLE" "$W/run/hello.tape"
cd "$W/run"
# VHS finds the runner's google-chrome by itself; VHS_NO_SANDBOX as in the recorded test
VHS_NO_SANDBOX=1 timeout 150 "$VHS" hello.tape
test -s hello.gif
test "$(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 hello.gif)" = '800,300'
cp hello.gif "$OUT/708.gif"
{
  "$VHS" --version
  echo "ttyd package $(dpkg-query -W -f='${Version}' ttyd)"
  echo "ffmpeg package $(dpkg-query -W -f='${Version}' ffmpeg)"
  google-chrome --version
  echo "sample hello.tape sha256 $(sha256sum < "$SAMPLE" | cut -d' ' -f1)"
  echo "vhs archive sha256 $(sha256sum < "$W/vhs.tar.gz" | cut -d' ' -f1)"
  echo "ttyd deb sha256 $(apt-cache show ttyd | awk '/^SHA256:/{h=$2} END{print h}')"
} > "$OUT/708.txt"
