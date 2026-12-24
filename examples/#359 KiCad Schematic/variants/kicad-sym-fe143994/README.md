# 0359: KiCad Schematic: `.kicad_sym`

Role: KiCad symbol library with the greeting's Value property, distinct from a schematic.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Required genuine toolchain not available/configured, unavailable / not verified. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
KiCad Symbol Editor: open/import hello.kicad_sym
```

Expected result: Greeting symbol with Value Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.kicad_sym`: `282187cb51a3956825f982795eadf5d64e709c8945ec917088986323ed03e992`

Primary sources:

- https://dev-docs.kicad.org/en/file-formats/sexpr-symbol-lib/
- https://dev-docs.kicad.org/en/file-formats/sexpr-schematic/
- https://docs.kicad.org/7.0/en/eeschema/eeschema.html
