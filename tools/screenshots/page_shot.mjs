// node page_shot.mjs URL OUT.png WIDTH HEIGHT SCALE PAD FIRST_SELECTOR LAST_SELECTOR
// Photographs a local page from the first element to the last one with the Chrome of the runner.
// All other hosts are blocked. SHOT_JS (optional) is a short expression that runs when the page is ready.
import { spawn } from 'node:child_process';
import { mkdtempSync, readFileSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';

const [url, out, width, height, scale, pad, first, last] = process.argv.slice(2);
const wait = ms => new Promise(done => setTimeout(done, ms));
const profile = mkdtempSync(join(tmpdir(), 'shot-'));
const chrome = spawn(process.env.CHROME || 'google-chrome', ['--headless=new', '--no-first-run', '--disable-gpu', '--hide-scrollbars',
  '--lang=en-US', '--host-resolver-rules=MAP * ~NOTFOUND , EXCLUDE 127.0.0.1', '--remote-debugging-port=0', '--user-data-dir=' + profile, 'about:blank'], { stdio: 'ignore' });
const stop = code => { chrome.kill(); process.exit(code); };
setTimeout(() => { console.error('timeout'); stop(1); }, 90000);
try {
  let port;
  for (let i = 0; i < 60 && !port; i++) {
    await wait(500);
    try { port = readFileSync(join(profile, 'DevToolsActivePort'), 'utf8').split('\n')[0]; } catch {}
  }
  const tabs = await (await fetch('http://127.0.0.1:' + port + '/json/list')).json();
  const socket = new WebSocket(tabs.find(t => t.type === 'page').webSocketDebuggerUrl);
  await new Promise((ok, bad) => { socket.onopen = ok; socket.onerror = bad; });
  let id = 0; const waiting = new Map();
  socket.onmessage = m => { const d = JSON.parse(m.data); if (d.id) { waiting.get(d.id)(d); waiting.delete(d.id); } };
  const call = async (method, params = {}) => {
    const d = await new Promise(ok => { waiting.set(++id, ok); socket.send(JSON.stringify({ id, method, params })); });
    if (d.error) throw new Error(method + ': ' + d.error.message);
    return d.result;
  };
  const js = async expression => {
    const r = await call('Runtime.evaluate', { expression, returnByValue: true, awaitPromise: true });
    if (r.exceptionDetails) throw new Error(r.exceptionDetails.exception?.description || r.exceptionDetails.text);
    return r.result.value;
  };
  await call('Emulation.setDeviceMetricsOverride', { width: +width, height: +height, deviceScaleFactor: +scale, mobile: false });
  await call('Page.navigate', { url });
  const until = async selector => {
    for (let i = 0; i < 90; i++) {
      await wait(500);
      if (await js(`document.readyState === 'complete' && !!document.querySelector(${JSON.stringify(selector)})`)) return;
    }
    throw new Error('not found: ' + selector);
  };
  await until(process.env.SHOT_JS ? 'body' : last);
  if (process.env.SHOT_JS) { await wait(1000); await js(process.env.SHOT_JS); await until(last); }
  await js('document.fonts.ready.then(() => true)'); await wait(700);
  const box = JSON.parse(await js(`(() => {
    const r = [${JSON.stringify(first)}, ${JSON.stringify(last)}].map(s => document.querySelector(s).getBoundingClientRect());
    const x = Math.min(...r.map(b => b.left)) + scrollX, y = Math.min(...r.map(b => b.top)) + scrollY;
    return JSON.stringify({ x, y, width: Math.max(...r.map(b => b.right)) + scrollX - x, height: Math.max(...r.map(b => b.bottom)) + scrollY - y });
  })()`));
  const clip = { x: Math.max(0, box.x - pad), y: Math.max(0, box.y - pad), scale: 1 };
  clip.width = box.x + box.width + +pad - clip.x; clip.height = box.y + box.height + +pad - clip.y;
  const shot = await call('Page.captureScreenshot', { format: 'png', clip, captureBeyondViewport: true });
  writeFileSync(out, Buffer.from(shot.data, 'base64'));
  stop(0);
} catch (error) { console.error(String(error.message || error)); stop(1); }
