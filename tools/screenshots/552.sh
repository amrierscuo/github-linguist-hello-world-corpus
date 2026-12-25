#!/usr/bin/env bash
# #552 Praat: Praat 7.0.02 (the recorded version, here the official Linux x64v3 edition instead of the Windows one)
# Terms of the picture: Praat 7.0.02 Info window, (c) 1992-2026 Paul Boersma, David Weenink, Anastasia Shchupak, GPL-3.0-or-later
set -eo pipefail
SRC="$PWD/examples/#552 Praat/hello.praat"
W="$(mktemp -d)"; cp "$SRC" "$W/hello.praat"; cd "$W"
echo "49db089d85cd27ede853184cccb2c26e5defc70e6ff366005aab844e8dbaaa06  hello.praat" | sha256sum -c -
sudo apt-get update -qq
sudo apt-get install -y -qq libgtk-3-0t64 libasound2t64 libpulse0 libjack-jackd2-0 >/dev/null
curl -fsSL --retry 3 --max-time 180 -o praat.tar.gz https://github.com/praat/praat.github.io/releases/download/v7.0.02/praat7002_linux-x64v3.tar.gz
echo "371c309e18198026af8b82fe2a0e92827645e43682e2fa54d849d2c19de79b1e  praat.tar.gz" | sha256sum -c -
tar -xzf praat.tar.gz
[ -x ./praat ] || { echo 'praat executable not found'; ls; exit 1; }
if ldd ./praat | grep 'not found'; then echo 'a library is missing'; exit 1; fi
VER="$(./praat --version)"

# Documented switches: --new-send runs the script inside the normal graphical Praat, so writeInfoLine opens the Info window.
# GDK_DPI_SCALE is GTK's own text scale.
GDK_BACKEND=x11 GDK_DPI_SCALE=1.5 ./praat --new-send --no-pref-files --no-plugins --hide-picture hello.praat > run.log 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
ID=""
for i in $(seq 1 60); do
  ID="$(xdotool search --onlyvisible --name 'Praat Info' 2>/dev/null | head -n1 || true)"
  [ -n "$ID" ] && break; sleep 1
done
[ -n "$ID" ] || { echo 'Info window not found'; tail -n 20 run.log; exit 1; }
sleep 5
xdotool windowsize "$ID" 540 280; xdotool windowmove "$ID" 600 420; xdotool windowraise "$ID"
sleep 2
import -window "$ID" +repage "$OUT/552.png"
[ "$(identify -format '%k' "$OUT/552.png")" -gt 10 ] || { echo 'picture looks blank'; exit 1; }
{ echo "$VER"; sha256sum hello.praat praat.tar.gz; } > "$OUT/552.txt"
