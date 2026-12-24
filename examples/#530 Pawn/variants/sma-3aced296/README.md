# 0530: Pawn: `.sma`

Role: AMX Mod X Pawn plugin: amxmodx include and plugin_init callback, not a console main.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Required genuine compiler/runtime, unavailable / not verified. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
AMX Mod X compiler: amxxpc hello.sma; load only on a local test server
```

Expected result: Hello, World! in the server log

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.sma`: `838dc2e7cd55213665d125ecbc0f9af8d2d0892d576a57651c53db6f8d405016`

Primary sources:

- https://www.amxmodx.org/doc/
- https://compuphase.com/pawn/pawn.htm
