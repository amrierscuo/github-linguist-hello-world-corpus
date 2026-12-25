#!/usr/bin/env bash
# #597 Ragel: Ragel 6.10 (Ubuntu 24.04 package 6.10-4), Graphviz 2.42.2
# Terms of the picture: State machine of this project's sample, exported by Ragel 6.10 and drawn with Graphviz. The chain is folded into three rows.
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#597 Ragel"
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends ragel graphviz
cp "$S/hello.rl" "$W/"; cd "$W"
# -V writes the machine as a Graphviz file, -p shows printable characters
ragel -V -p -o hello.dot hello.rl
# The machine is one line of 14 states. This only adds positions, so that the line folds into three rows.
cat > fold.py <<'PY'
import re, sys
src = open(sys.argv[1]).read()
edge = re.compile(r'^\t(\w+) -> (\w+) \[ label = "(.*)" \];$', re.M)
edges = [(m[1], m[2]) for m in edge.finditer(src)]
start = dict(edges)['ENTRY']
chain, seen = [start], {start}
nxt = {a: b for a, b in edges if a.isdigit()}
while chain[-1] in nxt and nxt[chain[-1]] not in seen:
    chain.append(nxt[chain[-1]]); seen.add(chain[-1])
assert len(chain) == 14, chain
COLS, DX, DY = 5, 86, 96
pos, rad = {}, {}
for i, n in enumerate(chain):
    row, col = divmod(i, COLS)
    pos[n] = (DX * (col if row % 2 == 0 else COLS - 1 - col), -DY * row); rad[n] = 23.4
rad[chain[-1]] = 27.4
extra = [a for a, b in edges if not a.isdigit()]
for k, n in enumerate(extra):
    pos[n] = (-70, 44 * k); rad[n] = 2
assert set(sum(map(list, edges), [])) == set(pos), 'unexpected states'
def place(m):
    (x1, y1), (x2, y2) = pos[m[1]], pos[m[2]]
    d = ((x2 - x1) ** 2 + (y2 - y1) ** 2) ** .5; ux, uy = (x2 - x1) / d, (y2 - y1) / d
    at = lambda s: (x1 + ux * s, y1 + uy * s)
    a, tip = rad[m[1]], d - rad[m[2]]; base = tip - 10
    pts = [at(tip), at(a), at(a + (base - a) / 3), at(a + 2 * (base - a) / 3), at(base)]
    p = ['%.1f,%.1f' % q for q in pts]
    mx, my = at((a + tip) / 2)
    lp = (mx + 18, my) if abs(ux) < .5 else (mx, my + 13)
    return '\t%s -> %s [ label = "%s", pos = "e,%s", lp = "%.1f,%.1f" ];' % (m[1], m[2], m[3], ' '.join(p), *lp)
out = edge.sub(place, src).rstrip()
assert out.endswith('}')
out = out[:-1] + ''.join('\t%s [ pos = "%.1f,%.1f" ];\n' % (n, *p) for n, p in pos.items()) + '}\n'
open(sys.argv[2], 'w').write(out)
PY
python3 fold.py hello.dot folded.dot
neato -n2 -Tpng -Gdpi=144 -Gpad=0.2 -Gbgcolor=white -Nfontname="DejaVu Sans" -Nfontsize=14 -Efontname="DejaVu Sans Mono Bold" -Efontsize=15 -o "$OUT/597.png" folded.dot
{ ragel --version | sed -n 1p; dot -V 2>&1; dpkg-query -W ragel graphviz; sha256sum hello.rl hello.dot; } > "$OUT/597.txt"
identify "$OUT/597.png"
