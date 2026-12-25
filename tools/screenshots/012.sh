#!/usr/bin/env bash
# #012 ANTLR: ANTLR 4.13.2 complete JAR (recorded version); Java 21 of the runner; Ghostscript from Ubuntu 24.04
# Terms of the picture: Parse tree drawn by ANTLR 4.13.2 TestRig, (c) The ANTLR Project, BSD-3-Clause
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#012 ANTLR"
JAVA="${JAVA_HOME_21_X64:-/usr}/bin"
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends ghostscript fonts-dejavu-core
curl -fsSL --retry 3 --max-time 120 -o "$W/antlr.jar" https://www.antlr.org/download/antlr-4.13.2-complete.jar
echo "eae2dfa119a64327444672aff63e9ec35a20180dc5b8090b7a6ab85125df4d76  $W/antlr.jar" | sha256sum -c -
cp "$S/Hello.g4" "$S/hello.txt" "$W/"
cd "$W"
"$JAVA/java" -jar antlr.jar -Werror -o build Hello.g4
"$JAVA/javac" -encoding UTF-8 -cp antlr.jar -d build build/*.java
# ANTLR's own TestRig draws the parse tree to PostScript, without opening a window
timeout 60 "$JAVA/java" -Djava.awt.headless=true -cp build:antlr.jar org.antlr.v4.gui.TestRig Hello message -ps tree.ps -encoding UTF-8 hello.txt
grep -F '(Hello, World!) show' tree.ps
# TestRig writes no "showpage"; add it to a copy so that Ghostscript puts out the page.
# Java names its fallback font "Dialog.plain", unknown to Ghostscript: DejaVu Sans is the font Java should have measured with.
{ cat tree.ps; echo showpage; } > page.ps
timeout 60 gs -q -dSAFER -dBATCH -dNOPAUSE -dEPSCrop -r500 -sDEVICE=png16m -dTextAlphaBits=4 -dGraphicsAlphaBits=4 \
  -sFONTPATH=/usr/share/fonts/truetype/dejavu -sSUBSTFONT=DejaVuSans -sOutputFile=tree-%d.png page.ps
convert tree-1.png -background white -alpha remove -trim +repage -bordercolor white -border 60 -strip "$OUT/012.png"
{ echo "tool: $("$JAVA/java" -jar antlr.jar 2>&1 | sed -n 1p)"; "$JAVA/java" -version 2>&1 | sed -n 1p; echo "Ghostscript $(gs --version)"
  sha256sum Hello.g4 hello.txt antlr.jar; } > "$OUT/012.txt"
identify "$OUT/012.png"
