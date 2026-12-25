# #392 Literate CoffeeScript: the compiler of the CoffeeScript project, npm package coffeescript 2.7.0 (MIT), on Node.js
. "$(dirname "$0")/lib.sh"
sample hello.litcoffee; sample package.json; cp "$D/hello.litcoffee" "$D/package.json" .
npm install --no-audit --no-fund --silent; node --version; npx coffee --version
echo ----; npx coffee hello.litcoffee | tee out.txt; echo ----
same "$(cat out.txt)" 'Hello, World!'
echo 'JavaScript made from the same file:'; npx coffee --print hello.litcoffee
echo 'the control has no closing quote:'
sed 's/World!"/World!/' hello.litcoffee > bad.litcoffee; refused npx coffee bad.litcoffee
echo 'the control has the sentence indented like code:'
sed '4s/^/    /' hello.litcoffee > text.litcoffee; sed -n 4p text.litcoffee
check() { npx coffee text.litcoffee 2>&1 | grep -m 1 -E 'Error|error'; return "${PIPESTATUS[0]}"; }; refused check
