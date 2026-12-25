# #326 JSON5: the format's reference implementation, json5 (MIT)
. "$(dirname "$0")/lib.sh"
npm install --silent --no-fund --no-audit --prefix "$W" json5@2.2.3; J="$W/node_modules/json5/lib/cli.js"
echo "json5 $(node "$J" --version), Node.js $(node --version)"
sample hello.json5
node "$J" "$D/hello.json5" | tee out.json; echo
same "$(jq -r .greeting out.json)" 'Hello, World!'
sed 's/greeting:/greeting/' "$D/hello.json5" > bad.json5; refused node "$J" --validate bad.json5
