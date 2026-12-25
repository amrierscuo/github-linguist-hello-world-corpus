#!/usr/bin/env bash
# #670 Smalltalk: GNU Smalltalk 3.2.5 (Debian 11 package for 32-bit x86; same upstream version as the evidence)
# Terms of the picture: VisualGST, the graphical browser of GNU Smalltalk 3.2.5, Free Software Foundation and contributors, GPL-2.0-or-later. Only its Transcript pane.
set -euo pipefail
N=670; F="examples/#670 Smalltalk/hello.st"; mkdir -p "$OUT"; T=$(mktemp -d)
cp "$F" "$T/hello.st"; cmp "$F" "$T/hello.st"; chmod 777 "$T"
bigwin() { (xdotool search --onlyvisible "$1" "$2" 2>/dev/null || true) | while read -r w; do
  g=$(xdotool getwindowgeometry --shell "$w" 2>/dev/null) || continue
  echo "$(( $(sed -n 's/^WIDTH=//p' <<<"$g") * $(sed -n 's/^HEIGHT=//p' <<<"$g") )) $w"; done | sort -n | tail -n 1 | cut -d' ' -f2; }
waitwin() { local w; for _ in $(seq 60); do w=$(bigwin "$@"); if [ -n "$w" ]; then echo "$w"; return 0; fi; sleep 1; done; echo 'window not found' >&2; return 1; }
cat > "$T/driver.st" <<'ST'
PackageLoader fileInPackage: 'VisualGST'.
VisualGST.GtkLauncher open.
VisualGST.GtkLauncher uniqueInstance resize: 760@540.
VisualGST.GtkLauncher uniqueInstance showHideBottomPane.
FileStream fileIn: 'hello.st'.
GTK.Gtk main.
Processor activeProcess suspend.
ST
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends x11-xserver-utils >/dev/null
xhost +local: >/dev/null 2>&1 || true
# 32-bit system: this old version hands the type numbers of GTK over as 32-bit values, which ends the program on 64-bit systems
docker run -d --name gst670 --platform linux/386 --ipc=host -e DISPLAY=:99 -e HOME=/tmp -e LANG=C.UTF-8 \
  -v /tmp/.X11-unix:/tmp/.X11-unix -v "$T":/w -w /w debian:bullseye-20240904 sleep 700 >/dev/null
trap 'docker rm -f gst670 >/dev/null 2>&1 || true' EXIT
# only the main archive of the final Debian 11 release, so that all packages fit together. The GTK module opens its libraries by their
# names without a version; Debian keeps those names in the development packages, so links with these names are made here
docker exec gst670 sh -c 'echo "deb http://deb.debian.org/debian bullseye main" > /etc/apt/sources.list
  apt-get update -qq || { echo "deb http://archive.debian.org/debian bullseye main" > /etc/apt/sources.list; apt-get -o Acquire::Check-Valid-Until=false update -qq; }
  DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends gnu-smalltalk-browser fonts-dejavu-core || exit 1
  for f in /usr/lib/i386-linux-gnu/lib*.so.[0-9]*; do b=${f%%.so.*}.so; [ -e "$b" ] || ln -s "$f" "$b"; done; ldconfig' > "$T/apt.log" 2>&1 || { tail -n 20 "$T/apt.log"; exit 1; }
docker exec gst670 dpkg --print-architecture
docker exec -d gst670 sh -c 'timeout 200 gst driver.st > /w/run.log 2>&1'
W=$(waitwin --name VisualGST) || { tail -n 40 "$T/run.log" || true; exit 1; }
sleep 8
W=$(bigwin --name VisualGST) || true
[ -n "$W" ] || { echo 'the window is gone'; tail -n 40 "$T/run.log"; exit 1; }
echo '== output of the program'; tail -n 20 "$T/run.log"
if grep -q 'Hello, World!' "$T/run.log"; then echo 'Transcript text went to stdout, not to the window' >&2; exit 1; fi
# the greeting is in the Transcript tab, behind the Workspace tab that is open at the start
xdotool mousemove --window "$W" 40 386 click 1; sleep 3
import -window "$W" "$OUT/debug/window.png"
# only this pane: the panes and buttons above show icons of other authors
convert "$OUT/debug/window.png" -crop 760x155+0+365 +repage -strip "$OUT/$N.png"
docker exec gst670 gst --version > "$T/ver.txt"
{ sed -n 1p "$T/ver.txt"
  docker exec gst670 dpkg-query -W gnu-smalltalk gnu-smalltalk-browser
  docker exec gst670 sh -c '. /etc/os-release; echo "$PRETTY_NAME $(cat /etc/debian_version) $(dpkg --print-architecture)"'
  echo "sample sha256 $(sha256sum < "$F" | cut -d' ' -f1)"
  echo 'downloads: Debian 11 packages, verified by apt signatures'; } > "$OUT/$N.txt"
