# 0337: JavaScript: `.jsfl`

Role: Adobe Animate JSFL script; log via host fl.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Node.js 22.20.0. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Adobe Animate: run hello.jsfl as a command
```

Expected result: Hello, World! in the log/value/response or geometry according to the role; PAC returns DIRECT without network.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.jsfl`: `156978da52aa831d15d70f73aa03ac4d8323ddc148c028bcb6ef95338aef40c3`

Primary sources:

- https://help.adobe.com/en_US/flash/cs/extend/flash_cs5_extending.pdf
- https://nodejs.org/api/console.html#consolelogdata-args
