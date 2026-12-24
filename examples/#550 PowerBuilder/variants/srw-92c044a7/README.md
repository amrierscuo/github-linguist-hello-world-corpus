# 0550: PowerBuilder: `.srw`

Role: Exportable PowerBuilder window object with the greeting as title and a MessageBox on open.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: original Appeon PowerBuilder; version to be recorded. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
PowerBuilder: import w_hello.srw into a test library and Open(w_hello) from an application
```

Expected result: Title and MessageBox Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `w_hello.srw`: `c31fd44de127e585c896a184ad44ed286f3b1827c91c488f6e38e401d8ad3722`

Primary sources:

- https://docs.appeon.com/pb2019r3/pbug/ch02s01.html
- https://www.appeon.com/system/files/product-manual/powerscript_reference_v2021.pdf
