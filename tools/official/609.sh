# #609 Redirect Rules: the development server of Netlify's own command line tool 27.33.0 (MIT), offline and without an account
. "$(dirname "$0")/lib.sh"
sample _redirects; sample hello.txt
npm install --silent --no-fund --no-audit --prefix cli netlify-cli@27.33.0
n=$W/cli/node_modules/.bin/netlify; $n --telemetry-disable >/dev/null; $n --version
serve() { # FOLDER: starts the server and waits until it gives hello.txt
  ( cd "$1" && exec "$n" dev --offline --no-open --dir . --port 8888 ) > "$1.log" 2>&1 & S=$!
  for _ in $(seq 60); do curl -fs -o /dev/null http://localhost:8888/hello.txt && return; sleep 1; done; echo "no answer"; cat "$1.log"; exit 1; }
end() { kill $S; wait $S 2>/dev/null || true; sed 's/\x1b\[[0-9;]*m//g' "$1.log" | grep -v '^$' | sed 's/^/  | /'; }
get() { curl -s -i "http://localhost:8888$1" | tr -d '\r' | grep -i '^HTTP\|^content-type\|^Hello' ; }
mkdir site; cp "$D/_redirects" "$D/hello.txt" site; serve site
echo '--- GET /hello'; get /hello; body=$(curl -s http://localhost:8888/hello); code=$(curl -s -o /dev/null -w '%{http_code}' http://localhost:8888/hello); end site
same "$code $body" '200 Hello, World!'
control() { # FOLDER RULE: the same site with other rules must not give the greeting at /hello
  mkdir "$1"; cp "$D/hello.txt" "$1"; echo "$2" > "$1/_redirects"; serve "$1"; echo "--- GET /hello with the rule: $2"
  code=$(curl -s -o /dev/null -w '%{http_code}' http://localhost:8888/hello); end "$1"; [ "$code" = 404 ] || { echo "CONTROL: answer $code"; exit 1; }; echo "PASS: answer 404"; }
control c1 '# no rule'
control c2 '/hello'
control c3 '/other /hello.txt 200'
