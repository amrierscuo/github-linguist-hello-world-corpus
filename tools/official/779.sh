# #779 X BitMap: bmtoa from X.Org's bitmap program (MIT)
. "$(dirname "$0")/lib.sh"
dpkg-query -W x11-apps
sample hello.xbm
bmtoa "$D/hello.xbm" | tee out.txt
python3 -I - out.txt <<'E'
import sys
row = open(sys.argv[1]).read().split(); assert len(row) == 1 and len(row[0]) == 104
text = bytes(sum((row[0][i * 8 + j] == '#') << j for j in range(8)) for i in range(13)).decode()
print(text); assert text == 'Hello, World!'; print('PASS: the 104 pixels spell the greeting')
E
sed 's/hello_width/hello_size/' "$D/hello.xbm" > bad.xbm; refused bmtoa bad.xbm
