#!/usr/bin/env bash
# run.sh NNN: starts a virtual screen, runs the capture script of one sample, and keeps small pictures of the screen to find problems.
set -uo pipefail
id=$1; here=$(cd "$(dirname "$0")" && pwd)
export OUT="$RUNNER_TEMP/out" SHOT="$here/page_shot.mjs"; mkdir -p "$OUT/debug"
if [ "$(uname)" = Linux ]; then
  sudo apt-get update -qq
  sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq xvfb xdotool x11-utils imagemagick wmctrl fonts-dejavu fonts-liberation poppler-utils >/dev/null
  export DISPLAY=:99
  Xvfb :99 -noreset -screen 0 1280x800x24 >/dev/null 2>&1 & screen=$!
  for _ in $(seq 20); do xdpyinfo >/dev/null 2>&1 && break; sleep 0.5; done
  ( for n in $(seq -w 1 60); do sleep 5; timeout 10 import -window root -resize 50% "$OUT/debug/$n.jpg" 2>/dev/null; done ) & watch=$!
fi
echo "$(date -u +%FT%TZ) $(uname -sr) runner image ${ImageOS:-} ${ImageVersion:-}" > "$OUT/$id.run"
# no pipe here: a program left open by the script would keep it open for ever
timeout -k 20 780 bash "$here/$id.sh" > "$OUT/$id.log" 2>&1 < /dev/null; code=$?; cat "$OUT/$id.log"
echo "$code" > "$OUT/$id.code"; echo "capture script ended with $code"
[ -z "${watch:-}" ] || kill "$watch" "$screen" 2>/dev/null
# identical pictures of the screen are not needed
if [ -d "$OUT/debug" ]; then ( cd "$OUT/debug"; last=; for f in *.jpg; do [ -f "$f" ] || continue; h=$(md5sum < "$f"); [ "$h" = "$last" ] && rm "$f"; last=$h; done ); fi
exit 0
