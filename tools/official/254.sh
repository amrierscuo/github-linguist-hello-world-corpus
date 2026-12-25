# #254 Glyph Bitmap Distribution Format: X.Org's bdftopcf and X server (MIT), which draws the greeting with the font
. "$(dirname "$0")/lib.sh"
dpkg-query -W xfonts-utils xvfb x11-utils; bdftopcf -v 2>&1 | sed -n 1p || true
sample hello.bdf
mkdir f; cp "$D/hello.bdf" f/; bdftopcf -o hello.pcf f/hello.bdf; ls -l hello.pcf
sed 's/^BITMAP$/PIXELS/' "$D/hello.bdf" > bad.bdf; refused bdftopcf -o bad.pcf bad.bdf
mkfontdir f; cat f/fonts.dir
screen :97
xset +fp "$W/f"; xset fp rehash; xlsfonts -fn '-corpus-*' | tee fonts.txt; grep -qi '^-corpus-original-' fonts.txt; echo 'PASS: the X server offers the font'
xmessage -fn "$(sed -n '2s/^[^ ]* //p' f/fonts.dir)" -buttons '' 'Hello, World!' & M=$!
sleep 3; import -window "$(xdotool search --class xmessage | tail -1)" shot.png; kill $M
convert shot.png -filter point -resize 400% "$OUT/254.png"; ls -l "$OUT/254.png"
