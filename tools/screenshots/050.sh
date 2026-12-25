#!/usr/bin/env bash
# #050 B (Formal Method): ProB 1.16.1 (the version in the evidence file); Ubuntu graphviz 2.42.2-9build1
# Terms of the picture: State space of our B machine, computed by ProB 1.16.1 (EPL-1.0) and drawn with Graphviz.
set -euo pipefail
ROOT="$PWD"
SAMPLE="$ROOT/examples/#050 B (Formal Method)/HelloWorld.mch"
W="$(mktemp -d)"
sudo apt-get update -qq
sudo apt-get install -y -qq graphviz
curl -fsSL --max-time 180 -o "$W/prob.tar.gz" https://stups.hhu-hosting.de/downloads/prob/tcltk/releases/1.16.1/ProB.linux64.tar.gz
echo "e9f0c74a6bbf177c9146d01869afa1c4276f5fc8d3b670f31b0230f035753bef  $W/prob.tar.gz" | sha256sum -c -
mkdir "$W/tool" "$W/run"
tar -xzf "$W/prob.tar.gz" -C "$W/tool"
PROBCLI="$W/tool/ProB/probcli"
test -x "$PROBCLI"
cp -- "$SAMPLE" "$W/run/HelloWorld.mch"
cd "$W/run"

# documented command: -dot <Cmd> <File>; keep the first graph that shows the greeting
CHOSEN=""
timeout 90 "$PROBCLI" HelloWorld.mch -mc 10 -dot state_space state_space.dot > log1.txt 2>&1 || true
if grep -q 'Hello, World!' state_space.dot 2>/dev/null; then CHOSEN=state_space; fi
if [ -z "$CHOSEN" ]; then
  timeout 90 "$PROBCLI" HelloWorld.mch -init -dot current_state current_state.dot > log2.txt 2>&1 || true
  if grep -q 'Hello, World!' current_state.dot 2>/dev/null; then CHOSEN=current_state; fi
fi
if [ -z "$CHOSEN" ]; then
  echo 'No graph with the greeting; tool messages follow'
  cat log1.txt log2.txt || true
  exit 1
fi

# -G/-N/-E are only defaults: attributes written by ProB in the file win
dot -Tpng -Gdpi=200 -Nfontname='DejaVu Sans' -Efontname='DejaVu Sans' "$CHOSEN.dot" -o graph.png
convert graph.png -background white -alpha remove -alpha off -trim +repage -bordercolor white -border 30 -strip "$OUT/050.png"

"$PROBCLI" -version > ver.txt 2>&1 || true
{
  grep -iE 'prob' ver.txt | sed -n '1,2p' || true
  echo "graphviz package $(dpkg-query -W -f='${Version}' graphviz)"
  echo "graph: probcli -dot $CHOSEN"
  echo "sample HelloWorld.mch sha256 $(sha256sum < "$SAMPLE" | cut -d' ' -f1)"
  echo "ProB.linux64.tar.gz sha256 $(sha256sum < "$W/prob.tar.gz" | cut -d' ' -f1)"
} > "$OUT/050.txt"
identify -format '%wx%h\n' "$OUT/050.png"
