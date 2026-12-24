# 0376: Lasso: `.lasso`

Role: Alias extension for the same text format as the main source.

Origin: Byte-identical copy of the original corpus source: examples/#376 Lasso/hello.lasso9.

Required toolchain: original Lasso9; version to be recorded. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, by the directory of the variant:

```text
Use the toolchain from the main README on the file hello.lasso; any generated files and renames required by the compiler go in a working directory.
```

Expected result: stdout Hello, World! followed by newline.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been subject to a new test of the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.lasso`: `d14bbe0b20f4b5e8c8691bf03a8dadc548be880e3067d1bf83ae4f90f2c12764`

Primary sources:

- https://lassoguide.com/operations/command-line-tools.html
- https://lassoguide.com/language/variables.html
