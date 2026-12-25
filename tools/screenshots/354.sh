#!/usr/bin/env bash
# #354 Kaitai Struct: Kaitai Web IDE stable, build a02d396 of 2025-09-06, with Kaitai Struct compiler 0.11.0
# Terms of the picture: This project's format and data file in the Kaitai Web IDE (compiler 0.11.0), Kaitai Project, GPL-3.0.
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#354 Kaitai Struct"
C=5ae2a3a65c07134aa52ec2cb5e6e9385e7ff18aa
# ready-made copy of the IDE, the way its README describes for local use
git init -q "$W/ide"
git -C "$W/ide" remote add origin https://github.com/kaitai-io/ide-kaitai-io.github.io
timeout 300 git -C "$W/ide" fetch -q --depth 1 origin "$C"
git -C "$W/ide" checkout -q "$C"
test "$(git -C "$W/ide" rev-parse HEAD)" = "$C"
mkdir "$W/ide/sample"; cp "$S/greeting.ksy" "$S/greeting.bin" "$W/ide/sample/"
python3 -m http.server 8354 --bind 127.0.0.1 --directory "$W/ide" > "$W/server.log" 2>&1 &
SRV=$!; trap 'kill "$SRV" 2>/dev/null || true' EXIT
for i in $(seq 30); do curl -fsS -o /dev/null http://127.0.0.1:8354/index.html 2>/dev/null && break; sleep 1; done
# Close the welcome window with its own button, then hand over both files to the function behind the IDE's upload and drag and drop.
export SHOT_JS='(async () => {
  const z = ms => new Promise(r => setTimeout(r, ms));
  const until = async (f, w) => { for (let i = 0; i < 50; i++) { if (f()) return; await z(500); } throw new Error("not ready: " + w); };
  const tree = () => document.querySelector("#parsedDataTree");
  await until(() => window.kaitaiIde && kaitaiIde.app && tree() && tree().querySelector(".jstree-anchor"), "ide");
  document.querySelector("#welcomeModal button[data-a11y-dialog-hide]").click();
  const app = kaitaiIde.app;
  for (const name of ["greeting.bin", "greeting.ksy"]) {
    const answer = await fetch("/sample/" + name);
    if (!answer.ok) throw new Error(name);
    const data = await answer.blob();
    await app.addNewFiles([{ file: { name }, read: mode => mode === "text" ? data.text() : data.arrayBuffer() }]);
    await z(2500);
  }
  await until(() => /message\s*=\s*Hello, World!/.test(tree().textContent), "parsed greeting");
  await until(() => !document.querySelector(".errorWindow"), "no error panel");
  app.ui.hexViewer.resize();
  app.ui.hexViewer.setSelection(3, 15);
  await z(1000);
  // everything except the file list: one element to capture exactly
  app.ui.layout.getLayoutNodeById("mainArea").element[0].id = "shotArea";
  return true;
})()'
node "$SHOT" http://127.0.0.1:8354/index.html "$OUT/354.png" 1500 540 1.5 0 "#shotArea" "#shotArea"
{ echo "Kaitai Web IDE $(grep -oE 'commitId = "[0-9a-f]{40}"' "$W/ide/js/v1/app.js" | sed -n 1p), copy $C"
  echo "kaitai-struct-compiler $(grep -oE '"0\.11\.[0-9]+"' "$W/ide/lib/_npm/kaitai-struct-compiler/kaitai-struct-compiler.js" | sed -n 1p)"
  ( cd "$S" && sha256sum greeting.ksy greeting.bin ); } > "$OUT/354.txt"
identify "$OUT/354.png"
