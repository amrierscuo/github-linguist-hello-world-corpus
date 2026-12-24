# 0401: Lua: `.nse`

Role: Nmap NSE with prerule and greeting action; performs no scans.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Lua 5.4.8 native Linux build from original sources. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
nmap --script-help hello.nse (offline, loads descriptor; action to be verified in original harness without target)
```

Expected result: NSE registers the descriptor; action returns Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.nse`: `ca521774b0b7c7a373901a1487b54c48f3170d491bc793e48427094f182b87a6`

Primary sources:

- https://nmap.org/book/nse-script-format.html
- https://www.lua.org/manual/5.4/
