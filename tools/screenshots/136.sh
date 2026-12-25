#!/usr/bin/env bash
# #136 Cooklang: CookCLI 0.37.0 (recorded version, Linux musl build); Google Chrome of the runner
# Terms of the picture: Recipe page of CookCLI 0.37.0, (c) 2021-2023 Alexey Dubovskoy, MIT. Button icons: Heroicons, (c) 2020 Refactoring UI Inc., MIT.
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#136 Cooklang"
sudo apt-get update -qq
sudo apt-get install -y -qq --no-install-recommends fonts-noto-color-emoji
curl -fsSL --retry 3 --max-time 120 -o "$W/cook-x86_64-unknown-linux-musl.tar.gz" https://github.com/cooklang/cookcli/releases/download/v0.37.0/cook-x86_64-unknown-linux-musl.tar.gz
echo "73366635acc24a483f566e2d3cf3ed6b31028f61a22048c6dd6066b051b2ba28  $W/cook-x86_64-unknown-linux-musl.tar.gz" | sha256sum -c -
mkdir "$W/bin" "$W/recipes"
tar -xzf "$W/cook-x86_64-unknown-linux-musl.tar.gz" -C "$W/bin"
COOK=$(find "$W/bin" -type f -name cook | sed -n 1p); chmod +x "$COOK"
cp "$S/hello.cook" "$W/recipes/"
# local server only (default: localhost), no account, no sync, no update
"$COOK" server --port 9080 "$W/recipes" > "$W/server.log" 2>&1 &
SRV=$!
trap 'kill "$SRV" 2>/dev/null || true' EXIT
URL=""
for i in $(seq 60); do
  for p in hello.cook hello; do
    if curl -fsS --max-time 5 -o "$W/page.html" "http://127.0.0.1:9080/recipe/$p" 2>/dev/null \
       && grep -q 'id="recipe-body"' "$W/page.html"; then URL="http://127.0.0.1:9080/recipe/$p"; break 2; fi
  done
  sleep 1
done
test -n "$URL"
grep -F 'Hello, World!' "$W/page.html" > /dev/null
# From the recipe title to the end of the recipe: the top bar with the program's icon stays out
node "$SHOT" "$URL" "$OUT/136.png" 820 1200 2 20 "main h1" "#recipe-body"
{ echo "tool: $("$COOK" --version)"; google-chrome --version
  ( cd "$W/recipes" && sha256sum hello.cook ); ( cd "$W" && sha256sum cook-x86_64-unknown-linux-musl.tar.gz ); } > "$OUT/136.txt"
identify "$OUT/136.png"
