#!/usr/bin/env bash
# #569 Pyret: pyret-embed 0.1.11 (built from pyret-lang commit 2b4a64e). The recorded test used Pyret CLI 0.1.29 instead
# Terms of the picture: Pyret editor (code.pyret.org), (c) 2014 Joe Gibbs Politz and others, Apache-2.0. Icons: Font Awesome 4.6.3 by Dave Gandy, SIL OFL 1.1.
set -euo pipefail
S="$PWD/examples/#569 Pyret/hello.arr"
U=https://registry.npmjs.org/pyret-embed/-/pyret-embed-0.1.11.tgz
SRI='FkaNVaQGakP20n+KFZDKeNG0uO5Zbd4u+LLqVz8S2HNEo1cvp/aMeWEjuZyi57J6UWb09JD7dXmHXvDJ5LoAmg=='
W=$(mktemp -d); mkdir -p "$OUT" "$W/site"
HP=; CP=
trap 'kill $HP $CP 2>/dev/null || true' EXIT
curl -fsSL -o "$W/p.tgz" "$U"
[ "$(openssl dgst -sha512 -binary "$W/p.tgz" | base64 -w0)" = "$SRI" ]
tar -xzf "$W/p.tgz" -C "$W/site" --strip-components=1
cp "$S" "$W/site/hello.arr"
cat > "$W/site/index.html" <<'EOF'
<!doctype html><meta charset="utf-8"><title>Pyret</title>
<style>html,body,#pyret{margin:0;height:100%}</style>
<div id="pyret"></div>
<script type="module">
import { makeEmbedConfig } from '/dist/pyret.js';
const code = await (await fetch('/hello.arr')).text();
await makeEmbedConfig({
  container: document.getElementById('pyret'),
  src: '/dist/build/web/editor.embed.html',
  options: { footerStyle: 'hide' },
  state: { definitionsAtLastRun: code, interactionsSinceLastRun: [], editorContents: code, replContents: '' }
});
</script>
EOF
python3 -m http.server 8123 --bind 127.0.0.1 --directory "$W/site" >"$W/http.log" 2>&1 & HP=$!
google-chrome --headless=new --no-sandbox --disable-gpu --no-first-run --user-data-dir="$W/chrome" --remote-debugging-port=9222 about:blank >"$W/chrome.log" 2>&1 & CP=$!
cat > "$W/shot.mjs" <<'EOF'
import { writeFileSync } from 'node:fs';
const [, , url, w, h, before, ready, out] = process.argv;
const sleep = ms => new Promise(r => setTimeout(r, ms));
let t;
for (let i = 0; i < 40 && !t; i++) {
  try { t = (await (await fetch('http://127.0.0.1:9222/json/list')).json()).find(x => x.type === 'page'); } catch {}
  if (!t) await sleep(500);
}
if (!t) throw Error('Chrome did not answer');
const ws = new WebSocket(t.webSocketDebuggerUrl);
await new Promise((ok, no) => { ws.onopen = ok; ws.onerror = no; });
let n = 0; const waiting = new Map();
ws.onmessage = e => { const m = JSON.parse(e.data); if (m.id) { waiting.get(m.id)?.(m); waiting.delete(m.id); } };
const send = (method, params = {}) => new Promise(ok => { const id = ++n; waiting.set(id, ok); ws.send(JSON.stringify({ id, method, params })); });
const js = async expression => (await send('Runtime.evaluate', { expression, returnByValue: true, awaitPromise: true })).result?.result?.value;
await send('Emulation.setDeviceMetricsOverride', { width: +w, height: +h, deviceScaleFactor: 2, mobile: false });
await send('Page.navigate', { url });
const until = async (expr, what) => { for (let i = 0; i < 120; i++) { if (await js(expr) === true) return; await sleep(500); } throw Error('Timeout: ' + what); };
if (before) await until(before, 'page start');
await until(ready, 'greeting');
await sleep(2000);
const r = await send('Page.captureScreenshot', { format: 'png' });
writeFileSync(out, Buffer.from(r.result.data, 'base64'));
ws.close();
EOF
# The editor sits in two nested frames of the same local origin; #output is its interactions pane.
READY="(()=>{try{const d=document.querySelector('iframe').contentDocument.querySelector('iframe').contentDocument;const o=d.querySelector('#output');return !!o&&o.textContent.includes('Hello, World!');}catch(e){return false;}})()"
node "$W/shot.mjs" http://127.0.0.1:8123/index.html 680 460 "" "$READY" "$OUT/569.png"
{ node -p 'const p=JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"));p.name+" "+p.version' "$W/site/package.json"
  google-chrome --version
  echo "sample sha256: $(sha256sum < "$S" | cut -d' ' -f1)"
  echo "download $U sha256: $(sha256sum < "$W/p.tgz" | cut -d' ' -f1)"; } > "$OUT/569.txt"
test -s "$OUT/569.png"
