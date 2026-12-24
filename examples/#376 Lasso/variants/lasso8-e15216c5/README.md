# 0376: Lasso: `.lasso8`

Role: Lasso 8 bracket syntax template with a string expression; distinct from the Lasso 9 template.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: original Lasso9; version to be recorded. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Lasso 8: serve the template hello.lasso8 from a test host
```

Expected result: Hello, World! in the rendering

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.lasso8`: `0431588ad84fbfc41ca0c7e1341ab5d0586ec5a47237fc88be6b8f095c75821a`

Primary sources:

- https://www.lassosoft.com/Lasso-8-Documentation
- https://lassoguide.com/operations/command-line-tools.html
- https://lassoguide.com/language/variables.html
