# #508 OpenType Feature File: Adobe's AFDKO (Apache-2.0), by the author of the format's specification; makeotf runs its feature compiler on an empty font made here
. "$(dirname "$0")/lib.sh"
python3 -m venv v; v/bin/pip install -q afdko==5.0.1; v/bin/pip show afdko | sed -n 1,2p; export PATH="$W/v/bin:$PATH"
python - <<'E'
from fontTools.fontBuilder import FontBuilder
from fontTools.pens.t2CharStringPen import T2CharStringPen
names = ['.notdef', 'space']; shape = T2CharStringPen(500, None).getCharString()
f = FontBuilder(1000, isTTF=False); f.setupGlyphOrder(names); f.setupCharacterMap({32: 'space'})
f.setupCFF('CorpusBase-Regular', {'FullName': 'Corpus Base'}, {n: shape for n in names}, {})
f.setupHorizontalMetrics({n: (500, 0) for n in names}); f.setupHorizontalHeader(ascent=800, descent=-200)
f.setupNameTable({'familyName': 'Corpus Base', 'styleName': 'Regular', 'fullName': 'Corpus Base', 'psName': 'CorpusBase-Regular'}); f.setupOS2(); f.setupPost(); f.save('base.otf')
E
sample hello.fea
{ command -v makeotf && command -v tx; } || { echo 'tools in this version:'; ls v/bin; exit 1; }
tx -t1 base.otf base.pfa
makeotf -overrideMenuNames -f base.pfa -ff "$D/hello.fea" -o out.otf
python - <<'E' | tee names.txt
from fontTools.ttLib import TTFont
for r in TTFont('out.otf')['name'].names: print(r.platformID, r.nameID, r.toUnicode())
E
grep -qE '^3 4 Hello, World!$' names.txt; echo 'PASS: name 4 of the compiled font is the greeting'
sed 's/^} name;//' "$D/hello.fea" > bad.fea; refused makeotf -overrideMenuNames -f base.pfa -ff bad.fea -o bad.otf
