# #781 X PixMap: cxpm and sxpm from X.Org's libXpm (MIT), the format's own library
. "$(dirname "$0")/lib.sh"
dpkg-query -W xpmutils
sample hello.xpm
cxpm "$D/hello.xpm"; echo "cxpm exit code $?"
sed 's/^"82 9 2 1"/"82 x 2 1"/' "$D/hello.xpm" > bad.xpm; refused cxpm bad.xpm
screen :96
sxpm "$D/hello.xpm" & S=$!; sleep 3
import -window "$(xdotool search --class sxpm | tail -1)" shot.png; kill $S
identify shot.png; convert shot.png -filter point -resize 800% "$OUT/781.png"; ls -l "$OUT/781.png"
