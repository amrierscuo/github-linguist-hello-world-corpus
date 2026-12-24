# 0472: Nim: `.nimble`

Role: Nimble manifest in NimScript with metadata and hello task.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Nim1.6.14 Ubuntu, backend C/GCC. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
nimble hello
```

Expected result: Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.nimble`: `c9cbdcadd41ecac468bfc3894695dc1d6233a260b57cb2183cc9452da33961de`

Primary sources:

- https://github.com/nim-lang/nimble#creating-packages
- https://nim-lang.org/docs/tut1.html
