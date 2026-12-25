#!/usr/bin/env bash
# #426 Mermaid: Mermaid 11.12.0 (the version in the evidence file) through @mermaid-js/mermaid-cli 11.12.0, with the runner's Google Chrome
# Terms of the picture: Our flowchart sample, drawn by Mermaid 11.12.0 (MIT).
set -euo pipefail
ROOT="$PWD"
SAMPLE="$ROOT/examples/#426 Mermaid/hello.mmd"
W="$(mktemp -d)"
cd "$W"
export PUPPETEER_SKIP_DOWNLOAD=true
npm install --ignore-scripts --no-audit --no-fund --silent mermaid@11.12.0 @mermaid-js/mermaid-cli@11.12.0 puppeteer@23.11.1
CHROME="$(command -v google-chrome)"
printf '{"executablePath":"%s","headless":true}\n' "$CHROME" > puppeteer.json
cp -- "$SAMPLE" hello.mmd
timeout 90 ./node_modules/.bin/mmdc -p puppeteer.json -i hello.mmd -o node.png -b white -s 4
test -s node.png
convert node.png -bordercolor white -border 60 -strip "$OUT/426.png"
test "$(identify -format '%k' "$OUT/426.png")" -gt 10

# one single copy of Mermaid must be installed, the tested version
test "$(find node_modules -path '*/mermaid/package.json' -not -path '*/dist/*' | wc -l)" -eq 1
{
  echo "mermaid $(node -p "require('./node_modules/mermaid/package.json').version")"
  echo "mermaid-cli $(./node_modules/.bin/mmdc --version)"
  "$CHROME" --version
  echo "sample hello.mmd sha256 $(sha256sum < "$SAMPLE" | cut -d' ' -f1)"
  node -e "const p=require('./package-lock.json').packages;for(const k of ['mermaid','@mermaid-js/mermaid-cli','puppeteer'])console.log(k,p['node_modules/'+k].version,p['node_modules/'+k].integrity)"
} > "$OUT/426.txt"
identify -format '%wx%h\n' "$OUT/426.png"
