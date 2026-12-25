#!/usr/bin/env bash
# #612 Ren'Py: Ren'Py SDK 8.6.1.26111705 (same as the recorded test)
# Terms of the picture: Drawn by Ren'Py (Tom Rothamel and contributors, MIT) with its default CC0 interface
set -euo pipefail
S="$PWD/examples/#612 Ren'Py/game/script.rpy"
U=https://github.com/renpy/renpy/releases/download/8.6.1.26111705/renpy-8.6.1-sdk.tar.bz2
H=4d76d88f690ff7d600218dad3941dfddb88e2104e107367a0600a17364335509
W=$(mktemp -d); G="$W/hello"; mkdir -p "$OUT" "$G/game" "$W/saves"
P=
trap 'kill $P 2>/dev/null || true' EXIT
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends libgl1 libegl1 libgles2 libgl1-mesa-dri libxcursor1 libxi6 libxrandr2 libxfixes3 libxss1 libxkbcommon0 libxext6 >/dev/null
curl -fsSL -o "$W/sdk.tar.bz2" "$U"
echo "$H  $W/sdk.tar.bz2" | sha256sum -c -
tar -xjf "$W/sdk.tar.bz2" -C "$W"
cd "$W/renpy-8.6.1-sdk"
export SDL_AUDIODRIVER=dummy LIBGL_ALWAYS_SOFTWARE=1 RENPY_DISABLE_JOYSTICK=1 RENPY_PATH_TO_SAVES="$W/saves"
# A new project with Ren'Py's own default interface, made with the documented command.
timeout 120 ./renpy.sh launcher generate_gui "$G" --start --width 1280 --height 720 >"$W/gui.log" 2>&1
# The unchanged sample is the script of the game.
rm -f "$G/game/script.rpy" "$G/game/script.rpyc"
cp "$S" "$G/game/script.rpy"
# Larger dialogue text, a documented setting of the generated interface (default 22).
sed -i -E 's/^define gui\.text_size = .*/define gui.text_size = 44/' "$G/game/gui.rpy"
grep -q '^define gui.text_size = 44' "$G/game/gui.rpy"
RENPY_SKIP_MAIN_MENU=1 RENPY_SKIP_SPLASHSCREEN=1 RENPY_DISABLE_FULLSCREEN=1 ./renpy.sh "$G" run >"$W/run.log" 2>&1 & P=$!
# the largest window that is shown, also when it has no title
biggest() { local a id; while read -r a id; do if xwininfo -id "$id" 2>/dev/null | grep -q IsViewable; then echo "$id"; return 0; fi; done < <(xwininfo -root -tree 2>/dev/null | sed -nE 's/^ +(0x[0-9a-f]+) .* ([0-9]+)x([0-9]+)\+-?[0-9]+\+-?[0-9]+ .*/\2 \3 \1/p' | awk '{print $1*$2, $3}' | sort -rn); return 0; }
# waits until two pictures of the window, taken 3 seconds apart, are equal and not of one colour
still() { local a= b=; for _ in $(seq 25); do import -window "$1" still.png; b=$(convert still.png rgb:- | sha256sum); if [ "$a" = "$b" ] && [ "$(identify -format %k still.png)" -gt 20 ]; then return 0; fi; a=$b; sleep 3; done; echo 'the window keeps changing'; return 1; }
ID=; for _ in $(seq 30); do sleep 2; ID=$(biggest); [ -n "$ID" ] && break; done
[ -n "$ID" ] || { echo 'window not found'; tail -n 30 "$W/run.log"; xwininfo -root -tree; exit 1; }
sleep 10; ID=$(biggest); xwininfo -id "$ID" | grep -E 'xwininfo|Width|Height'; still "$ID"
sleep 1
import -window "$ID" "$OUT/612.png"
{ ./renpy.sh --version 2>&1 | tail -n 1
  echo 'interface: generate_gui --start, 1280x720, gui.text_size 44'
  echo "sample sha256: $(sha256sum < "$S" | cut -d' ' -f1)"
  echo "download $U sha256: $H"; } > "$OUT/612.txt"
test -s "$OUT/612.png"
