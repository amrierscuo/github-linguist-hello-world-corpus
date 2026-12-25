#!/usr/bin/env bash
# #385 Limbo: Inferno source, commit 36616fe590c21a8d04981dcce15db66639f7bbd7 (April 2026), built as hosted emu for Linux 386; the evidence used the Fourth Edition 20091218 for Windows
# Terms of the picture: Hosted Inferno, Vita Nuova Holdings and Lucent Technologies, MIT License. Inferno and Limbo are trademarks of Vita Nuova.
set -euo pipefail
C=36616fe590c21a8d04981dcce15db66639f7bbd7
W="$RUNNER_TEMP/inf"; ROOT="$W/inferno"; mkdir -p "$ROOT"
SRC='examples/#385 Limbo/hello.b'
sudo dpkg --add-architecture i386; sudo apt-get update -qq
sudo apt-get install -y -qq gcc-multilib libc6-dev-i386 libx11-dev:i386 libxext-dev:i386
curl -fsSL --retry 3 -o "$W/inferno.tgz" "https://codeload.github.com/inferno-os/inferno-os/tar.gz/$C"
tar -xzf "$W/inferno.tgz" -C "$ROOT" --strip-components=1
# FreeType is a submodule of the source: same commit, from its own repository
FT=546237e1bbbb1269b5f76a878ea5eed3c8e268b5
curl -fsSL --retry 3 -o "$W/freetype.tgz" "https://codeload.github.com/freetype/freetype/tar.gz/$FT"
mkdir -p "$ROOT/libfreetype/libfreetype"; tar -xzf "$W/freetype.tgz" -C "$ROOT/libfreetype/libfreetype" --strip-components=1
cd "$ROOT"
mkdir -p $(cat lib/emptydirs) usr/corpus
# same mkconfig as the project's own Dockerfile
{ echo "ROOT=$ROOT"; echo TKSTYLE=std; echo SYSHOST=Linux; echo SYSTARG=Linux; echo OBJTYPE=386; echo 'OBJDIR=$SYSTARG/$OBJTYPE'; echo '<$ROOT/mkfiles/mkhost-$SYSHOST'; echo '<$ROOT/mkfiles/mkfile-$SYSTARG-$OBJTYPE'; } > mkconfig
# makemk.sh invites you to adjust its compiler lines: build 32-bit on a 64-bit host
sed -i -e 's/^CC="p gcc -c /CC="p gcc -m32 -c /' -e 's/^LD="p gcc"/LD="p gcc -m32"/' makemk.sh
sh ./makemk.sh > "$W/makemk.log" 2>&1 || { tail -40 "$W/makemk.log"; exit 1; }
export PATH="$ROOT/Linux/386/bin:$PATH"
mk emunuke > "$W/build.log" 2>&1 || true
mk emuinstall >> "$W/build.log" 2>&1 || { tail -60 "$W/build.log"; exit 1; }
cd - >/dev/null
cp "$SRC" "$ROOT/usr/corpus/hello.b"; cmp "$SRC" "$ROOT/usr/corpus/hello.b"
VERA=/fonts/vera/vera/vera.14.font; MONO=/fonts/vera/veramono/veramono.16.font
emu -g500x290 -f "$VERA" -r"$ROOT" wm/wm sh -c "cd /usr/corpus; wm/sh -w 490 -h 280 -f $MONO" > "$W/emu.log" 2>&1 &
PID=$!
ID=""; for i in $(seq 60); do ID=$(xdotool search --onlyvisible --class inferno 2>/dev/null | head -1 || true); [ -n "$ID" ] && break; sleep 1; done; [ -n "$ID" ]
sleep 4
xdotool windowmove "$ID" 0 0; xdotool windowfocus "$ID" 2>/dev/null || true
xdotool mousemove 250 180 click 1; sleep 1
xdotool type --delay 80 'limbo hello.b'; xdotool key Return
for i in $(seq 20); do [ -s "$ROOT/usr/corpus/hello.dis" ] && break; sleep 1; done; test -s "$ROOT/usr/corpus/hello.dis"
sleep 1; xdotool type --delay 80 './hello'; xdotool key Return
sleep 3; xdotool mousemove 1200 780; sleep 1
import -window "$ID" "$OUT/385.png"
{ echo "Inferno source commit $C"; grep VERSION "$ROOT/include/version.h" || true; echo "sample: $(sha256sum < "$SRC" | cut -d' ' -f1)"; echo "source archive: $(sha256sum < "$W/inferno.tgz" | cut -d' ' -f1)"; echo "FreeType commit $FT"; echo "hello.dis: $(sha256sum < "$ROOT/usr/corpus/hello.dis" | cut -d' ' -f1)"; echo "fonts: Bitstream Vera"; } > "$OUT/385.txt"
kill "$PID" 2>/dev/null || true
