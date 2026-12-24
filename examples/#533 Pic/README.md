# #533 Pic

Canonical entry `Pic`, type `markup`, language_id `425`.

Draw a labeled box with the Pic preprocessor and render it as text.

## Toolchain and reproduction

Genuine GNU Pic and groff ASCII renderer, GNU pic (groff) version 1.23.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Authentic GNU Pic/groff 1.23.0.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
pic hello.pic; groff -p -Tascii hello.pic
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Pic generates troff primitives; groff makes a box with Hello, World! text. A grotty warning about the thickness of the line does not prevent rendering.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.gnu.org/software/groff/manual/groff.html#Pictures](https://www.gnu.org/software/groff/manual/groff.html#Pictures)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pic` | [hello.pic](hello.pic) verified |
| `.chem` | [hello.chem](variants/chem-e7e80156/hello.chem) created; verification pending |
