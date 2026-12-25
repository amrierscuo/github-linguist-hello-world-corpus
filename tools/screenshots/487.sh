#!/usr/bin/env bash
# #487 OMNeT++ NED: OMNeT++ 6.5.0 (same as the evidence), official GUI container u26.04-6.5.0
# Terms of the picture: OMNeT++ 6.5.0 Qtenv, (c) Andras Varga, Academic Public License 1.1, non-commercial use only. Some toolbar icons: Google Material Icons, Apache-2.0.
set -euo pipefail
N=487; SRC="$PWD/examples/#487 OMNeT++ NED"
IMG=ghcr.io/omnetpp/omnetpp-gui@sha256:df0b0964d0d87403d68299596f7c4d4ff91c87d18c3f0f205c1e7ef02d099845
W=/tmp/omnet$N; mkdir -p "$W" "$OUT"
for f in Greeting.msg Hello.ned HelloWorld.cc omnetpp.ini; do cp "$SRC/$f" "$W/"; cmp "$SRC/$f" "$W/$f"; done
cat > "$W/.qtenvrc" <<'INI'
[General]
mainwindow-geom=@Rect(0 0 860 560)
display-timeline=false
mainwin-right-splitter-orientation=vert
mainwin-bottom-splittersizes=180, 680
mainwin-right-splittersizes-vert=300, 200
INI
docker pull -q "$IMG"
U=(--user "$(id -u):$(id -g)" -e HOME=/w -v "$W:/w" -w /w)
docker run --rm "${U[@]}" "$IMG" bash -c 'source /opt/omnetpp-6.5.0/setenv >/dev/null && opp_makemake -f --deep -o hello && make MODE=release'
trap 'docker rm -f qtenv >/dev/null 2>&1 || true' EXIT
docker run -d --name qtenv --network host --ipc host "${U[@]}" -e DISPLAY=:99 -e QT_X11_NO_MITSHM=1 -v /tmp/.X11-unix:/tmp/.X11-unix "$IMG" \
  bash -c 'source /opt/omnetpp-6.5.0/setenv >/dev/null && ./hello -u Qtenv -c General -r 0 -f omnetpp.ini'
id=
for i in $(seq 60); do
  id=$(xdotool search --onlyvisible --name 'OMNeT' 2>/dev/null | tail -1 || true)
  [ -n "$id" ] && break; sleep 1
done
[ -n "$id" ] || { docker logs qtenv; exit 1; }
sleep 6
import -window "$id" "$OUT/$N.png"
{ echo "OMNeT++ 6.5.0 Qtenv, image $IMG"; (cd "$SRC"; sha256sum Greeting.msg Hello.ned HelloWorld.cc omnetpp.ini); } > "$OUT/$N.txt"
