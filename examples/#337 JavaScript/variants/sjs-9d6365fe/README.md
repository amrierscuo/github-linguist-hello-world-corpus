# 0337: JavaScript: `.sjs`

Role: CommonJS server JavaScript module for a compatible host; exports the value instead of requiring console.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Node.js 22.20.0. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Compatible .sjs host: import hello.sjs and call hello()
```

Expected result: Hello, World! in the log/value/response or geometry according to the role; PAC returns DIRECT without network.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.sjs`: `9358232ad0fd0753a9c25200d334bfa2017c8e402eef88537e5389fdf917ed08`

Primary sources:

- https://www.marklogic.com/
- https://nodejs.org/api/console.html#consolelogdata-args
