# 0337: JavaScript: `.jscad`

Role: OpenJSCAD: letter segments converted into path2 geometries.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Node.js 22.20.0. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
OpenJSCAD/modeling: load hello.jscad and call main
```

Expected result: Hello, World! in the log/value/response or geometry according to the role; PAC returns DIRECT without network.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.jscad`: `4f65f03e95787496ce4454f3b553e4c642e3863d5374d0814f73e148e41daa6d`

Primary sources:

- https://openjscad.xyz/docs/module-modeling_text.html
- https://nodejs.org/api/console.html#consolelogdata-args
