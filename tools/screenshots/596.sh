#!/usr/bin/env bash
# #596 Racket: Racket 8.18 [cs] full distribution with DrRacket (same version as the evidence file)
# Terms of the picture: DrRacket 8.18, the Racket project, MIT or Apache-2.0
set -euo pipefail
S="$PWD/examples/#596 Racket/hello.rkt"
W=$(mktemp -d)
pick(){ local best= area=0 id WINDOW X Y WIDTH HEIGHT SCREEN
  for id in $(xdotool search --onlyvisible --name "$1" 2>/dev/null || true); do
    WIDTH=0; HEIGHT=0; eval "$(xdotool getwindowgeometry --shell "$id" 2>/dev/null || true)"
    if [ $((WIDTH*HEIGHT)) -gt "$area" ]; then area=$((WIDTH*HEIGHT)); best=$id; fi
  done; echo "$best"; }
waitwin(){ local id; for _ in $(seq 60); do id=$(pick "$1"); if [ -n "$id" ]; then echo "$id"; return 0; fi; sleep 1; done; echo "window not found: $1" >&2; return 1; }

sudo apt-get update -qq
sudo apt-get install -y -qq libgtk-3-0t64 libcairo2 libpango-1.0-0 >/dev/null
URL=https://download.racket-lang.org/installers/8.18/racket-8.18-x86_64-linux-cs.sh
curl -fsSL --retry 3 -o "$W/racket.sh" "$URL"
echo "72dfa7602edfe5bd2761af246709ebe93e0fd7f3a0fe98e39bd00418ab7abc70  $W/racket.sh" | sha256sum -c -
sh "$W/racket.sh" --in-place --dest "$W/racket" </dev/null >/dev/null
export PATH="$W/racket/bin:$PATH" XDG_CONFIG_HOME="$W/config" XDG_DATA_HOME="$W/data" XDG_CACHE_HOME="$W/cache"
# same as Edit > Preferences > Font: size 14
racket -l racket/base -l racket/file -e "(make-directory* (find-system-path 'pref-dir))" \
  -e "(put-preferences (list 'plt:framework-pref:framework:standard-style-list:font-size) (list 14))"
mkdir "$W/hello"; cp "$S" "$W/hello/hello.rkt"; cd "$W/hello"

drracket hello.rkt >"$W/log" 2>&1 & P=$!
WIN=$(waitwin 'hello\.rkt')
xdotool windowmove "$WIN" 0 0; xdotool windowsize "$WIN" 640 480; sleep 10
xdotool windowfocus "$WIN" 2>/dev/null || true; sleep 1
xdotool key F5; sleep 12           # Racket > Run
xdotool mousemove 1270 790; sleep 1
import -window "$WIN" "$OUT/596.png"
{ racket --version; sha256sum hello.rkt; echo "72dfa7602edfe5bd2761af246709ebe93e0fd7f3a0fe98e39bd00418ab7abc70  racket-8.18-x86_64-linux-cs.sh"; echo "$URL"; } > "$OUT/596.txt"
kill "$P" 2>/dev/null || true
