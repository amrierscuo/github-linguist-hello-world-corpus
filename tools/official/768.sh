# #768 WebVTT: the WebVTT parser and validator of the W3C (CC0-1.0)
. "$(dirname "$0")/lib.sh"
C=986949ecadd60411ae889c4520d4d2a9847d9fb7; curl -fsSL "https://codeload.github.com/w3c/webvtt.js/tar.gz/$C" | tar -xz --strip-components=1; echo "w3c/webvtt.js $C, Node.js $(node --version)"
cat > check.cjs <<'E'
const { WebVTTParser } = require('./parser.js');
const r = new WebVTTParser().parse(require('fs').readFileSync(process.argv[2], 'utf8'), 'subtitles/captions/descriptions');
for (const c of r.cues) console.log(`cue ${c.id}, ${c.startTime} s to ${c.endTime} s: ${c.text}`);
for (const e of r.errors) console.log(`error on line ${e.line}: ${e.message}`);
process.exit(r.errors.length ? 1 : 0);
E
sample hello.vtt
node check.cjs "$D/hello.vtt" | tee out.txt
same "$(cat out.txt)" 'cue greeting, 0 s to 2 s: Hello, World!'
sed 's/-->/->/' "$D/hello.vtt" > bad.vtt; refused node check.cjs bad.vtt
