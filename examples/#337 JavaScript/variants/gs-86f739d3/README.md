# 0337: JavaScript: `.gs`

Role: Google Apps Script, explicit routine hello and Logger.log.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Node.js 22.20.0. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Run hello in the Apps Script editor; read the project's local log
```

Expected result: Hello, World! in the log/value/response or geometry according to the role; PAC returns DIRECT without network.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.gs`: `0a0249c44cde6bd323ba20a7e9e04f4950bebea75064fcff5ace476ad3181f92`

Primary sources:

- https://developers.google.com/apps-script/reference/base/logger
- https://nodejs.org/api/console.html#consolelogdata-args
