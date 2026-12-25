#!/usr/bin/env bash
# #515 Oz: Mozart 2.0.1 (official .deb, same SHA-256 as the evidence file), Ubuntu Tcl/Tk 8.6
# Terms of the picture: Oz Browser of the Mozart Programming System 2.0.1, (c) Université catholique de Louvain, BSD-2-Clause.
set -eo pipefail
SRC="$PWD/examples/#515 Oz/hello.oz"
W="$(mktemp -d)"; cp "$SRC" "$W/hello.oz"; cd "$W"
echo "35c832485a18cf475ff7c294714c13b1f4164ffac125181793b75ab21d7a5bf2  hello.oz" | sha256sum -c -
sudo apt-get update -qq
sudo apt-get install -y -qq tcl8.6 tk8.6 tcl8.6-dev tk8.6-dev libx11-dev g++ >/dev/null
curl -fsSL --retry 3 --max-time 120 -o mozart2.deb https://github.com/mozart/mozart2/releases/download/v2.0.1/mozart2-2.0.1-x86_64-linux.deb
echo "e9a956a43246cac61073d9bb5b6e5d35beeb256df124aa161137fa1636cc9e53  mozart2.deb" | sha256sum -c -
dpkg-deb -x mozart2.deb dist
export OZHOME="$W/dist/usr" PATH="$W/dist/usr/bin:$PATH"
WISH='ozwish from the package'
if ldd "$OZHOME/bin/ozwish" | grep 'not found'; then
  # the package was built for Tcl/Tk 8.5: rebuild Mozart's own small ozwish from the same tag with Tcl/Tk 8.6
  curl -fsSL --retry 3 --max-time 60 -o unixmain.cc https://raw.githubusercontent.com/mozart/mozart2/v2.0.1/wish/unixmain.cc
  g++ -O1 -fpermissive -w -DUSE_INTERP_RESULT=1 -I/usr/include/tcl8.6 -o ozwish.new unixmain.cc -ltk8.6 -ltcl8.6 -lX11 -lpthread
  install -m755 ozwish.new "$OZHOME/bin/ozwish"
  WISH="ozwish rebuilt from tag v2.0.1, unixmain.cc sha256 $(sha256sum < unixmain.cc | cut -d' ' -f1)"
fi
cat > shot.oz <<'EOF'
functor
import
   Browser
define
   Browse = Browser.browse
   {Browser.object option(special xSize:460 ySize:220)}
   {Browser.object option(representation strings:true)}
\insert 'hello.oz'
   {Delay 3000}
   {Browser.object option(layout size:24)}
   {Delay 90000}
end
EOF
timeout 60 ozc -x shot.oz -o shot-oz
timeout 120 ozengine shot-oz > run.log 2>&1 &
PID=$!; trap 'kill $PID 2>/dev/null || true' EXIT
ID=""
for i in $(seq 1 60); do
  ID="$(xdotool search --onlyvisible --name '^Oz Browser$' 2>/dev/null | head -n1 || true)"
  [ -n "$ID" ] && break; sleep 1
done
[ -n "$ID" ] || { echo 'Oz Browser window not found'; tail -n 20 run.log; exit 1; }
sleep 8
import -window "$ID" +repage "$OUT/515.png"
[ "$(identify -format '%k' "$OUT/515.png")" -gt 3 ] || { echo 'picture looks blank'; exit 1; }
{ echo "Mozart package version: $(dpkg-deb -f mozart2.deb Version)"; echo "$WISH"; sha256sum hello.oz mozart2.deb; } > "$OUT/515.txt"
