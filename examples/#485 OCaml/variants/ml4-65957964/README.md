# 0485: OCaml: `.ml4`

Role: Standard OCaml source as textual input to the Camlp4 preprocessor; does not introduce undocumented grammar extensions.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: OCaml 4.14.1. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
In a working directory: camlp4o hello.ml4 > hello.ml; ocaml hello.ml
```

Expected result: Hello, World! and LF after Camlp4 preprocessing and OCaml interpretation.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.
- Camlp4 original compatible unprepared. No evidence is inherited from the main OCaml.

SHA-256 of variant files:

- `hello.ml4`: `c299624d78a2d8dbde0f49b30bc937b30531ddf5d6e7684eb554a5b4fe51b7d1`

Primary sources:

- https://github.com/ocaml/camlp4
- https://caml.inria.fr/pub/old_caml_site/camlp4/tutorial/tutorial003.html
- https://ocaml.org/manual/5.4/programs.html
