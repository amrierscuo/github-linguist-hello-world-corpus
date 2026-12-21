#!/usr/bin/env bash
# usage: run_case.sh <case name> <schematic> <seconds>
# Opens the schematic in EAGLE, which lists its texts with texts.ulp and exports the drawing.
# Expects W (work folder with eagle/, home/) and OUT (results). EAGLE runs without network.
set -uo pipefail
name=$1; sch=$2; limit=$3; v=$(cd "$(dirname "$0")" && pwd)
c="$OUT/$name"; mkdir -p "$c"; cp "$sch" "$W/open.sch"; cp "$v/texts.ulp" "$W/texts.ulp"
printf '%s\n' '#usage "done"' 'output("/out/current/done.txt", "wt") printf("done\n");' > "$W/done.ulp"
cat > "$W/steps.scr" <<'SCR'
SET CONFIRM YES;
RUN '/w/texts.ulp';
WINDOW FIT;
EXPORT IMAGE '/out/current/schematic.png' 300;
RUN '/w/done.ulp';
SCR
for try in 1 2 3; do
echo "--- start $try"
docker rm -f eagle > /dev/null 2>&1
docker run -d --name eagle --network none --ipc host -e DISPLAY="$DISPLAY" -e HOME=/w/home -e LANG=C \
  -v /tmp/.X11-unix:/tmp/.X11-unix -v "$W":/w -v "$c":/out/current eagle770 \
  /w/eagle/bin/eagle -C "SCRIPT '/w/steps.scr';" /w/open.sch > /dev/null
python3 "$v/drive.py" "$c" "$limit" eagle | tee "$c/steps$try.txt"; code=${PIPESTATUS[0]}
docker logs eagle 2>&1 | tail -20 | tee "$c/eagle_console$try.txt"
[ "$code" = 3 ] || break
done
docker rm -f eagle > /dev/null 2>&1
sudo chown -R "$(id -u)" "$c" "$W/home"
echo "=== $name: texts EAGLE reports (sheet, layer, value)"; cat "$c/texts.txt" 2>/dev/null || echo "(none)"
