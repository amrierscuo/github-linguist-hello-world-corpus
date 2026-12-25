#!/usr/bin/env bash
# #803 ZIL: ZILF and ZAPF 1.9 as in the evidence, and Frotz 2.55 with its own window (SDL Frotz), built from the official source
# Terms of the picture: SDL Frotz 2.55 (Stefan Jokisch, Aldo Cumani, David Griffith and contributors), GPL-2.0-or-later. Story compiled with ZILF 1.9.
# The evidence used Frotz 2.54 in text mode; the window version of 2.54 does not compile with the current system headers.
set -euo pipefail
N=803; F="$PWD/examples/#803 ZIL/hello.zil"; mkdir -p "$OUT"; T=$(mktemp -d)
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends build-essential pkg-config git libsdl2-dev libsdl2-mixer-dev libfreetype-dev libjpeg-dev libpng-dev zlib1g-dev >/dev/null
mkdir "$T/build" "$T/zilf"
cp "$F" "$T/hello.zil"; cmp "$F" "$T/hello.zil"; cd "$T"
curl -fsSL --retry 3 -o zilf.tar.gz https://github.com/taradinoc/zilf/releases/download/1.9/zilf-1.9.0-linux-x64.tar.gz
echo '06ff0e59eff6e6896fd9ce71d16c100365abbc537cf030f2bd31beb9384d0155  zilf.tar.gz' | sha256sum -c -
tar xzf zilf.tar.gz -C zilf
ZILF=$(find "$T/zilf" -type f -name zilf | head -n 1); ZAPF=$(find "$T/zilf" -type f -name zapf | head -n 1)
[ -n "$ZILF" ] && [ -n "$ZAPF" ]; chmod +x "$ZILF" "$ZAPF"
"$ZILF" build hello.zil build/hello.zap -S
"$ZAPF" build/hello.zap
test -s build/hello.z3
git clone -q --depth 1 --branch 2.55 https://gitlab.com/DavidGriffith/frotz.git frotz
make -C frotz sdl > make.log 2>&1 || { grep -n -A3 'error:' make.log | head -n 40; tail -n 5 make.log; exit 1; }
make -C frotz dumb >> make.log 2>&1 || { tail -n 30 make.log; exit 1; }
timeout 20 frotz/dfrotz -m build/hello.z3 </dev/null > text.txt; grep -q 'Hello, World!' text.txt; echo 'text check: Hello, World!'
# the largest window that is shown, also when it has no title
biggest() { local a id; while read -r a id; do if xwininfo -id "$id" 2>/dev/null | grep -q IsViewable; then echo "$id"; return 0; fi; done < <(xwininfo -root -tree 2>/dev/null | sed -nE 's/^ +(0x[0-9a-f]+) .* ([0-9]+)x([0-9]+)\+-?[0-9]+\+-?[0-9]+ .*/\2 \3 \1/p' | awk '{print $1*$2, $3}' | sort -rn); return 0; }
export HOME="$T" SDL_AUDIODRIVER=dummy
frotz/sfrotz -q build/hello.z3 > run.log 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
W=""; for _ in $(seq 30); do sleep 1; W=$(biggest); [ -n "$W" ] && break; done
[ -n "$W" ] || { echo 'window not found'; cat run.log; xwininfo -root -tree; exit 1; }
sleep 4; W=$(biggest); xwininfo -id "$W" | grep -E 'xwininfo|Width|Height'
import -window "$W" "$OUT/$N.png"; mogrify -strip "$OUT/$N.png"
kill -0 "$PID"
{ echo "ZILF $("$ZILF" --version 2>&1 | head -n 1)"; frotz/sfrotz -v 2>&1 | head -n 8 || true
  echo "frotz source: https://gitlab.com/DavidGriffith/frotz tag 2.55 commit $(git -C frotz rev-parse HEAD)"
  sha256sum zilf.tar.gz; echo "hello.z3 sha256 $(sha256sum < build/hello.z3 | cut -d' ' -f1)"
  echo "sample sha256 $(sha256sum < hello.zil | cut -d' ' -f1)"; } > "$OUT/$N.txt"
