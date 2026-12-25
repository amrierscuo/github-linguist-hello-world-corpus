#!/usr/bin/env bash
# #081 Bru: Bruno desktop 4.2.1 (same number as the recorded command-line tool), driven by playwright-core 1.62.1
# Terms of the picture: Bruno 4.2.1, (c) 2022 Anoop M D, Anusree P S and Contributors, MIT. Icons: Tabler, (c) 2020 Pawel Kuna, MIT. Dog logo: OpenMoji, CC BY-SA 4.0.
# Opens the unchanged request in the Bruno app, sends it to a local server, takes the window content.
set -euo pipefail
SRC="$PWD/examples/#081 Bru"; W=/tmp/bru081; C=/tmp/hello-bru
mkdir -p "$W" "$C" "$OUT" /tmp/cfg/bruno /tmp/cfg/Bruno; cd "$W"
curl -fsSLo bruno.deb https://github.com/usebruno/bruno/releases/download/v4.2.1/bruno_4.2.1_amd64_linux.deb
echo '7c36f0d7f15899bb48ab298d362da2741edc392c702faf13dd96ee12afd47a88  bruno.deb' | sha256sum -c -
sudo apt-get update -qq; sudo apt-get install -y libasound2t64 ./bruno.deb
for f in hello.bru hello.txt bruno.json; do cp "$SRC/$f" "$C/"; cmp "$SRC/$f" "$C/$f"; done
cat > prefs.json <<'J'
{"maximized":false,"window-bounds":{"x":0,"y":0,"width":1200,"height":620},"lastOpenedCollections":["/tmp/hello-bru"],"preferences":{"onboarding":{"hasLaunchedBefore":true,"hasSeenWelcomeModal":true,"lastSeenVersion":"4.2.1"},"ai":{"enabled":false}}}
J
echo '{"collections":[{"path":"/tmp/hello-bru","securityConfig":{"jsSandboxMode":"safe"}}]}' > sec.json
for d in bruno Bruno; do cp prefs.json /tmp/cfg/$d/preferences.json; cp sec.json /tmp/cfg/$d/collection-security.json; done
python3 -m http.server 8765 --bind 127.0.0.1 --directory "$C" >/dev/null 2>&1 & SRV=$!
trap 'kill $SRV 2>/dev/null || true' EXIT
for i in $(seq 20); do curl -fs http://127.0.0.1:8765/hello.txt >/dev/null && break; sleep 0.5; done
npm init -y >/dev/null; PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1 npm i --no-audit --no-fund playwright-core@1.62.1
BIN=/opt/Bruno/bruno
[ -x "$BIN" ] || BIN=$(dpkg -L "$(dpkg-deb -f bruno.deb Package)" | grep -E '^/opt/[^/]+/bruno$' | head -1)
test -x "$BIN"
cat > shot.cjs <<'JS'
const { _electron } = require('playwright-core');
(async () => {
  const app = await _electron.launch({ executablePath: process.argv[2], args: ['--no-sandbox','--disable-gpu'], timeout: 60000,
    env: { ...process.env, XDG_CONFIG_HOME: '/tmp/cfg', PLAYWRIGHT: 'true', DISABLE_SINGLE_INSTANCE: 'true', DISABLE_SAMPLE_COLLECTION_IMPORT: 'true' } });
  try {
    const page = await app.firstWindow({ timeout: 60000 });
    page.setDefaultTimeout(30000);
    await page.locator('[data-app-state="loaded"]').waitFor({ timeout: 60000 });
    await page.getByTestId('sidebar-collection-row').filter({ hasText: 'Hello World corpus' }).click();
    await page.getByTestId('sidebar-collection-item-row').filter({ hasText: 'Hello World' }).first().click();
    await page.getByTestId('send-arrow-icon').click();
    await page.getByTestId('response-status-code').filter({ hasText: '200' }).waitFor();
    await page.getByTestId('response-pane').getByText('Hello, World!').first().waitFor();
    await page.waitForTimeout(1500);
    await page.screenshot({ path: process.argv[3] });
  } finally { await app.close(); }
})().catch(e => { console.error(e.message); process.exit(1); });
JS
timeout 180 node shot.cjs "$BIN" "$OUT/081.png"
{ echo 'Bruno desktop 4.2.1, playwright-core 1.62.1'
  (cd "$SRC"; sha256sum hello.bru hello.txt bruno.json); sha256sum bruno.deb; } > "$OUT/081.txt"
