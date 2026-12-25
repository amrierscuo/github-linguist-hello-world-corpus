#!/usr/bin/env bash
# #698 TLA: TLA+ tools 1.7.4 (the last fixed release; the recorded test used the rolling 1.8.0 build of 2026-10-06, which is no longer offered)
# Terms of the picture: State graph of this project's specification, found by the TLC model checker (TLA+ tools 1.7.4, MIT License) and drawn with Graphviz.
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#698 TLA"
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends graphviz
curl -fsSL --retry 3 --max-time 120 -o "$W/tla2tools.jar" https://github.com/tlaplus/tlaplus/releases/download/v1.7.4/tla2tools.jar
echo "bee4a54f3ee3d4afc347c3240ec2d9e93b075104  $W/tla2tools.jar" | sha1sum -c -
mkdir "$W/run"; cp "$S/Hello.tla" "$S/Hello.cfg" "$W/run/"; cd "$W/run"
timeout 120 java -XX:+UseParallelGC -cp "$W/tla2tools.jar" tlc2.TLC -workers 1 -cleanup -metadir "$W/states" -dump dot,colorize,actionlabels hello.dot -config Hello.cfg Hello.tla > tlc.log
grep -q 'No error has been found' tlc.log
grep -q 'Hello, World!' hello.dot
dot -Tpng -Gdpi=200 -Gpad=0.2 -Gbgcolor=white -Nfontname="DejaVu Sans" -Nfontsize=16 -Efontname="DejaVu Sans" -Efontsize=14 -o "$OUT/698.png" hello.dot
{ sed -n 's/^\(TLC2 Version.*\)$/\1/p' tlc.log; dot -V 2>&1; sha256sum Hello.tla Hello.cfg; ( cd "$W" && sha256sum tla2tools.jar ); } > "$OUT/698.txt"
identify "$OUT/698.png"
