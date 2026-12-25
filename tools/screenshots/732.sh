#!/usr/bin/env bash
# #732 Typst: typst 0.15.1 (the version in the evidence file)
# Terms of the picture: Our page, typeset by Typst 0.15.1 (Apache-2.0) in Libertinus Serif (OFL 1.1).
set -euo pipefail
ROOT="$PWD"
SAMPLE="$ROOT/examples/#732 Typst/hello.typ"
W="$(mktemp -d)"
curl -fsSL --max-time 120 -o "$W/typst.tar.xz" https://github.com/typst/typst/releases/download/v0.15.1/typst-x86_64-unknown-linux-musl.tar.xz
echo "a6d077d0a95eed5a2eba715b2dae06be954f624ccbf85758a03f389ded33118c  $W/typst.tar.xz" | sha256sum -c -
mkdir "$W/tool" "$W/run"
tar -xJf "$W/typst.tar.xz" -C "$W/tool"
TYPST="$W/tool/typst-x86_64-unknown-linux-musl/typst"
test -x "$TYPST"
cp -- "$SAMPLE" "$W/run/hello.typ"
cd "$W/run"
# only the fonts built into Typst, so the result is the same everywhere
timeout 60 "$TYPST" compile --ignore-system-fonts --ppi 220 hello.typ page.png
test -s page.png
cp page.png "$OUT/732.png"
{
  "$TYPST" --version
  echo "sample hello.typ sha256 $(sha256sum < "$SAMPLE" | cut -d' ' -f1)"
  echo "typst archive sha256 $(sha256sum < "$W/typst.tar.xz" | cut -d' ' -f1)"
} > "$OUT/732.txt"
identify -format '%wx%h\n' "$OUT/732.png"
