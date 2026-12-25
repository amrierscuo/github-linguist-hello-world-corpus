#!/usr/bin/env bash
# #314 Inno Setup: Inno Setup 6.7.4 (same version and file as the evidence); Ubuntu Wine 9.0~repack-4build3
# Terms of the picture: Setup built with Inno Setup 6.7.4 (Inno Setup License), shown under Wine 9.0 (LGPL-2.1-or-later).
# Accepted for the run: the Inno Setup License
set -eu
SRC="$PWD/examples/#314 Inno Setup/hello.iss"
T=/tmp/inno; mkdir -p "$T/out" "$OUT"

# Wine with 32-bit support; gnutls is needed for the signature checks made by the compiler
sudo dpkg --add-architecture i386
sudo apt-get update -q
sudo apt-get install -y -q --no-install-recommends wine wine32:i386 fonts-wine libgnutls30t64:i386 \
  libxrender1:i386 libxrandr2:i386 libxcomposite1:i386 libxi6:i386 libxcursor1:i386 libxinerama1:i386 libxfixes3:i386
WINE=$(command -v wine || command -v wine-stable)
WINESERVER=$(command -v wineserver || command -v wineserver-stable)

curl -fsSL --retry 3 -o "$T/innosetup-6.7.4.exe" https://github.com/jrsoftware/issrc/releases/download/is-6_7_4/innosetup-6.7.4.exe
echo "a549929319f9120716677c685535ca4671e4b937b5fdc87e2585f32d8eb30e8c  $T/innosetup-6.7.4.exe" | sha256sum -c -
cp "$SRC" "$T/hello.iss"
cmp "$SRC" "$T/hello.iss"

export WINEPREFIX=$T/wp WINEARCH=win32 WINEDEBUG=-all WINEDLLOVERRIDES="mscoree,mshtml="
timeout 120 "$WINE" wineboot -i
# Wine draws its own title bar (no window manager here); 192 dpi makes the small box readable
timeout 60 "$WINE" reg add 'HKCU\Software\Wine\X11 Driver' /v Decorated /t REG_SZ /d N /f
timeout 60 "$WINE" reg add 'HKCU\Control Panel\Desktop' /v LogPixels /t REG_DWORD /d 192 /f
timeout 60 "$WINESERVER" -w || true

cd "$T"
# silent install in portable mode; this skips the page that shows the Inno Setup License
timeout 120 "$WINE" innosetup-6.7.4.exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /CURRENTUSER /PORTABLE=1 '/DIR=C:\inno'
test -f "$WINEPREFIX/drive_c/inno/ISCC.exe"
timeout 90 "$WINE" 'C:\inno\ISCC.exe' '/OZ:\tmp\inno\out' 'Z:\tmp\inno\hello.iss' | tr -d '\r' | tee make.log
test -s out/hello-world-setup.exe

"$WINE" out/hello-world-setup.exe >/dev/null 2>&1 &
# the title is just "Setup": take the visible window with that exact title and a real size
id=""
for i in $(seq 60); do
  for w in $(xdotool search --onlyvisible --name '^Setup$' 2>/dev/null || true); do
    width=$(xdotool getwindowgeometry --shell "$w" 2>/dev/null | sed -n 's/^WIDTH=//p' || true)
    if [ "${width:-0}" -gt 100 ]; then id=$w; fi
  done
  [ -n "$id" ] && break
  sleep 1
done
[ -n "$id" ] || { echo 'message box not found'; import -window root "$OUT/314_debug.png"; "$WINESERVER" -k || true; exit 1; }
sleep 2
import -window "$id" "$OUT/314.png"
identify "$OUT/314.png"
# OK is never pressed, so the wizard does not open and nothing is installed
"$WINESERVER" -k || true

{
  grep -m1 'Compiler engine version' make.log
  "$WINE" --version
  dpkg-query -W -f='${Package}:${Architecture} ${Version}\n' wine wine32 fonts-wine
  echo "sample $(sha256sum < "$SRC" | cut -d' ' -f1)  hello.iss"
  echo "download $(sha256sum < innosetup-6.7.4.exe | cut -d' ' -f1)  innosetup-6.7.4.exe"
  echo "setup $(sha256sum < out/hello-world-setup.exe | cut -d' ' -f1)  hello-world-setup.exe"
} > "$OUT/314.txt"
cat "$OUT/314.txt"
