# #245 Gherkin

Run a Gherkin scenario that composes the greeting for the recipient World.

## Toolchain

Node.js v22.20.0; official Cucumber.js 13.3.0

## Commands and procedure

npm install; npx cucumber-js --require steps.cjs hello.feature

## Expected result

One scenario and three steps passed; Then compares exactly Hello, World!.

## Status

syntax and behavior verified.

steps.cjs is the glue required by Gherkin semantics. The original Cucumber runner interprets Given/When/Then and the real JSON report attests three passed steps; no custom parser.

Actual verification of 2026-10-08T12:17:26.464731+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Screenshot

![Screenshot of the Gherkin sample](verification/screenshot_20261224.png)

Scenarios part of the HTML report that Cucumber.js 13.3.0 wrote, shown in Google Chrome. The feature was opened with its own button. The summary above it was left out. The recorded test ran on Windows and wrote its report as JSON.

Cucumber.js, © Julien Biezemans and contributors, with an HTML report © 2022 SmartBear Software and contributors and © Cucumber Ltd. All are under the MIT License, and the notices are kept with the image. Icons: Font Awesome Free by Fonticons, Inc., CC BY 4.0. The image is excluded from the project's MIT License. [Cucumber.js notice](../../site/screenshots/cucumber-js-MIT.txt), [HTML report notice](../../site/screenshots/html-formatter-MIT.txt), [React components notice](../../site/screenshots/react-components-MIT.txt), [Cucumber](https://cucumber.io/), [Font Awesome](https://fontawesome.com/), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/245.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507349), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://cucumber.io/docs/gherkin/reference/](https://cucumber.io/docs/gherkin/reference/)
- [https://github.com/cucumber/cucumber-js](https://github.com/cucumber/cucumber-js)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.feature` | [hello.feature](hello.feature) verified |
| `.story` | [hello.story](variants/ext-story-2e73746f7279/hello.story) created; verification pending |
