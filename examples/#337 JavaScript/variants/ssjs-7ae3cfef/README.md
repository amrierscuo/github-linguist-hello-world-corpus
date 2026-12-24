# 0337: JavaScript: `.ssjs`

Role: Marketing Cloud SSJS with host function Write.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Node.js 22.20.0. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Marketing Cloud SSJS: run hello.ssjs in test content
```

Expected result: Hello, World! in the log/value/response or geometry according to the role; PAC returns DIRECT without network.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.ssjs`: `5f6705ea8cd589e45b1d91b4fdca9f63dc9d48b0a9c2b5135f978d818fbe0454`

Primary sources:

- https://developer.salesforce.com/docs/marketing/marketing-cloud/guide/ssjs_utilitiesWrite.html
- https://nodejs.org/api/console.html#consolelogdata-args
