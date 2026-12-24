# 0288: Hack: `.hhi`

Role: Hack HHI interface with declaration only; the implementation is in the .hack fixture.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: HHVM/Hack and hh_client typechecker; actual versions to be recorded. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
hh_client in a project that exposes hello.hhi and the related implementation; hhvm driver.hack
```

Expected result: Declaration of greeting(): string; driver prints Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.
- HHI and implementation must be configured as an external library interface, avoiding duplicate statements in the same project.

SHA-256 of variant files:

- `driver.hack`: `f0d3a9127b2b5314d4505c825137f6aa22e3e95e47aa32098a8d2af349498045`
- `hello.hhi`: `3bfa59fd2f621765b13cc70311275bf02f3dbdb63efb3fd22fb3f7309b195ce9`

Primary sources:

- https://docs.hhvm.com/hack/getting-started/getting-started
- https://docs.hhvm.com/hack/source-code-fundamentals/program-structure/
- https://hacklang.org/
