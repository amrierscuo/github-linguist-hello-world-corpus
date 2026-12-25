#!/usr/bin/env bash
# #460 NSIS: NSIS 3.11 (same version and archive as the evidence file); Ubuntu Wine 9.0~repack-4build3
# Terms of the picture: Installer built with NSIS 3.11 (zlib/libpng license), shown under Wine 9.0 (LGPL-2.1-or-later).
set -eu
SRC="$PWD/examples/#460 NSIS/hello.nsi"
T=/tmp/nsis; mkdir -p "$T" "$OUT"

# Wine with 32-bit support (the installer is a 32-bit program)
sudo dpkg --add-architecture i386
sudo apt-get update -q
sudo apt-get install -y -q --no-install-recommends unzip wine wine32:i386 fonts-wine \
  libxrender1:i386 libxrandr2:i386 libxcomposite1:i386 libxi6:i386 libxcursor1:i386 libxinerama1:i386 libxfixes3:i386
WINE=$(command -v wine || command -v wine-stable)
WINESERVER=$(command -v wineserver || command -v wineserver-stable)

# official NSIS archive
curl -fsSL --retry 3 -o "$T/nsis-3.11.zip" "https://downloads.sourceforge.net/project/nsis/NSIS%203/3.11/nsis-3.11.zip"
echo "c7d27f780ddb6cffb4730138cd1591e841f4b7edb155856901cdf5f214394fa1  $T/nsis-3.11.zip" | sha256sum -c -
unzip -q "$T/nsis-3.11.zip" -d "$T"
cp "$SRC" "$T/hello.nsi"
cmp "$SRC" "$T/hello.nsi"

# clean 32-bit prefix; the override avoids the offers to download Mono and Gecko
export WINEPREFIX=$T/wp WINEARCH=win32 WINEDEBUG=-all WINEDLLOVERRIDES="mscoree,mshtml="
timeout 120 "$WINE" wineboot -i
# Wine draws its own title bar (no window manager here); 192 dpi makes the small box readable
timeout 60 "$WINE" reg add 'HKCU\Software\Wine\X11 Driver' /v Decorated /t REG_SZ /d N /f
timeout 60 "$WINE" reg add 'HKCU\Control Panel\Desktop' /v LogPixels /t REG_DWORD /d 192 /f
timeout 60 "$WINESERVER" -w || true

cd "$T"
timeout 60 "$WINE" nsis-3.11/makensis.exe /V3 hello.nsi | tr -d '\r' | tee make.log
test -s HelloInstaller.exe

"$WINE" HelloInstaller.exe >/dev/null 2>&1 &
id=""
for i in $(seq 60); do
  id=$(xdotool search --onlyvisible --name '^Corpus Greeting Setup$' 2>/dev/null | tail -n 1 || true)
  [ -n "$id" ] && break
  sleep 1
done
[ -n "$id" ] || { echo 'message box not found'; import -window root "$OUT/460_debug.png"; "$WINESERVER" -k || true; exit 1; }
sleep 2
import -window "$id" "$OUT/460.png"
identify "$OUT/460.png"
"$WINESERVER" -k || true

{
  grep -m1 'MakeNSIS' make.log
  "$WINE" --version
  dpkg-query -W -f='${Package}:${Architecture} ${Version}\n' wine wine32 fonts-wine
  echo "sample $(sha256sum < "$SRC" | cut -d' ' -f1)  hello.nsi"
  echo "download $(sha256sum < nsis-3.11.zip | cut -d' ' -f1)  nsis-3.11.zip"
  echo "installer $(sha256sum < HelloInstaller.exe | cut -d' ' -f1)  HelloInstaller.exe"
} > "$OUT/460.txt"
cat "$OUT/460.txt"
