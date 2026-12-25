#!/usr/bin/env bash
# #313 Ink: Inky 0.15.2 (the evidence used the separate compiler inklecate 1.2.1; Inky bundles its own inklecate)
# Terms of the picture: Inky 0.15.2, (c) 2016 inkle Ltd., MIT. Toolbar icons: Entypo pictograms by Daniel Bruce, www.entypo.com, CC BY-SA 3.0.
set -euo pipefail
W="$RUNNER_TEMP/ink"; mkdir -p "$W/app" "$W/story" "$W/cfg/Inky"
SRC='examples/#313 Ink/hello.ink'
cp "$SRC" "$W/story/hello.ink"; cmp "$SRC" "$W/story/hello.ink"
curl -fsSL --retry 3 -o "$W/inky.zip" https://github.com/inkle/inky/releases/download/0.15.2/Inky_linux.zip
echo "7ed1d70760fa689d25aec851df49c9343d134946e30c9378f07067da9d942876  $W/inky.zip" | sha256sum -c -
unzip -q "$W/inky.zip" -d "$W/app"
BIN=$(find "$W/app" -maxdepth 3 -type f -name Inky | head -1); DIR=$(dirname "$BIN"); chmod +x "$BIN"
find "$DIR" -name inklecate_linux -exec chmod +x {} +
# Chromium's own sandbox helper needs root ownership and the setuid bit
sudo chown root:root "$DIR/chrome-sandbox"; sudo chmod 4755 "$DIR/chrome-sandbox"
# Inky's own view settings: light theme, larger text, no animation
printf '%s' '{"theme":"light","zoom":"150","animationEnabled":false}' > "$W/cfg/Inky/view-settings.json"
bigwin(){ for w in $(xdotool search --onlyvisible --name '.' 2>/dev/null); do eval "$(xdotool getwindowgeometry --shell "$w")"; echo "$((WIDTH*HEIGHT)) $w"; done | sort -n | tail -1 | cut -d' ' -f2; }
XDG_CONFIG_HOME="$W/cfg" "$BIN" --disable-gpu --remote-debugging-port=9222 '--remote-allow-origins=*' > "$W/inky.log" 2>&1 &
PID=$!
ID=""
for i in $(seq 60); do
  ID=$(bigwin || true); WIDTH=0; HEIGHT=0
  [ -z "$ID" ] || eval "$(xdotool getwindowgeometry --shell "$ID" 2>/dev/null || true)"
  # ignore small helper windows, wait for the editor itself
  if [ -n "$ID" ] && [ $((WIDTH*HEIGHT)) -gt 100000 ]; then break; fi
  ID=""; sleep 1
done
[ -n "$ID" ]
xdotool windowmove "$ID" 0 0 windowsize "$ID" 800 440
cat > "$W/open.mjs" <<'JS'
const file = process.argv[2];
const sleep = ms => new Promise(r => setTimeout(r, ms));
let page;
for (let i = 0; i < 60 && !page; i++) {
  try { page = (await (await fetch('http://127.0.0.1:9222/json')).json()).find(t => t.type === 'page' && t.url.includes('renderer/index.html')); } catch {}
  if (!page) await sleep(1000);
}
if (!page) throw new Error('no Inky page');
const ws = new WebSocket(page.webSocketDebuggerUrl);
await new Promise((ok, no) => { ws.onopen = ok; ws.onerror = no; });
let n = 0; const wait = new Map();
ws.onmessage = m => { const d = JSON.parse(m.data); wait.get(d.id)?.(d); };
const ev = expression => new Promise(r => { const id = ++n; wait.set(id, r); ws.send(JSON.stringify({ id, method: 'Runtime.evaluate', params: { expression, returnByValue: true } })); });
await sleep(3000);
// the same message that Inky's File > Open sends to its editor window
await ev(`require('electron').ipcRenderer.emit('set-project-main-ink-filepath', {}, ${JSON.stringify(file)}); 1`);
let ok = false;
for (let i = 0; i < 40 && !ok; i++) {
  const r = await ev(`document.querySelector('#player .innerText.active').innerText`);
  ok = String(r.result?.result?.value).includes('Hello, World!');
  if (!ok) await sleep(500);
}
if (!ok) console.error('greeting not played');
process.exit(ok ? 0 : 1);
JS
timeout 120 node "$W/open.mjs" "$W/story/hello.ink"
ID=$(bigwin); xdotool windowmove "$ID" 0 0 windowsize "$ID" 800 440; sleep 3
import -window "$ID" "$OUT/313.png"
{ echo "Inky 0.15.2 (release tag), Linux x64, inkle Ltd."; echo "sample: $(sha256sum < "$SRC" | cut -d' ' -f1)"; echo "Inky_linux.zip: $(sha256sum < "$W/inky.zip" | cut -d' ' -f1)"; identify "$OUT/313.png" | sed 's#.*/##'; } > "$OUT/313.txt"
kill "$PID" 2>/dev/null || true
