# #013 API Blueprint: Drafter.js 3.2.0, the JavaScript build of Drafter, the parser by Apiary, who made the format (MIT)
. "$(dirname "$0")/lib.sh"
node --version; npm pack --silent drafter.js@3.2.0 | xargs sha256sum
npm install --prefix .tools --ignore-scripts --no-audit --no-fund --silent drafter.js@3.2.0
sample hello.apib; sample verify.cjs; cp "$D/hello.apib" "$D/verify.cjs" .
echo ----; node verify.cjs .tools/node_modules/drafter.js; echo ----
cat > names.cjs <<'N'
const drafter = require('./.tools/node_modules/drafter.js');
const source = require('node:fs').readFileSync(process.argv[2], 'utf8');
(function walk(node) {
  if (!node || typeof node !== 'object') return;
  if (node.element === 'annotation') console.log('message of Drafter:', node.content);
  if (['category', 'resource', 'transition'].includes(node.element) && node.meta && node.meta.title) console.log(`${node.element}: ${node.meta.title.content}`);
  Object.values(node).forEach(walk);
})(drafter.parseSync(source, {requireBlueprintName: true}));
N
echo 'names that Drafter read:'; node names.cjs hello.apib | tee names.txt
grep -qx 'resource: Greeting' names.txt; grep -qx 'transition: Read the greeting' names.txt; echo 'PASS: Drafter read both English names'
echo 'the control has no API name:'
mkdir bad; cp verify.cjs bad/; sed '/^# Corpus Hello API$/d' hello.apib > bad/hello.apib; node names.cjs bad/hello.apib || true
check() { node bad/verify.cjs .tools/node_modules/drafter.js 2>&1 | grep -m 1 AssertionError; return "${PIPESTATUS[0]}"; }; refused check
