#!/usr/bin/env bash
# #245 Gherkin: Cucumber.js 13.3.0 (html-formatter 24.2.0)
# Terms of the picture: HTML report of Cucumber.js 13.3.0, (c) Cucumber Ltd, SmartBear Software, Julien Biezemans and contributors, MIT. Icons: Font Awesome Free by Fonticons, Inc., CC BY 4.0.
set -euo pipefail
OUT=$(realpath "$OUT"); W=$(mktemp -d); S="$PWD/examples/#245 Gherkin"
cp "$S/hello.feature" "$S/steps.cjs" "$S/package.json" "$W/"
cd "$W"
timeout 240 npm install --ignore-scripts --no-audit --no-fund --loglevel=error
test "$(npx --no-install cucumber-js --version)" = 13.3.0
# local report only: publishing is off by default and any switch for it is removed
env -u CUCUMBER_PUBLISH_ENABLED -u CUCUMBER_PUBLISH_TOKEN timeout 60 npx --no-install cucumber-js --require steps.cjs --format html:report.html hello.feature
test -s report.html
# a passed feature is folded at first: open it with a click on its own button
export SHOT_JS='(async () => {
  const z = ms => new Promise(r => setTimeout(r, ms));
  const row = () => document.querySelector("#report > article > section:nth-of-type(2) button[aria-expanded]");
  for (let i = 0; i < 60 && !row(); i++) await z(250);
  if (row().getAttribute("aria-expanded") !== "true") row().click();
  document.body.style.margin = "0 16px";   // the report has no margin of its own at this width
  await z(800);
  return true;
})()'
node "$SHOT" "file://$W/report.html" "$OUT/245.png" 520 700 2 14 "#report > article > section:nth-of-type(2)" "#report > article > section:nth-of-type(2) article ol > li:nth-child(3)"
{ echo "cucumber-js $(npx --no-install cucumber-js --version)"; echo "html-formatter $(node -p 'require("./node_modules/@cucumber/html-formatter/package.json").version')"
  sha256sum hello.feature steps.cjs package.json
  echo "npm integrity: $(node -p 'require("./package-lock.json").packages["node_modules/@cucumber/cucumber"].integrity')"; } > "$OUT/245.txt"
identify "$OUT/245.png"
