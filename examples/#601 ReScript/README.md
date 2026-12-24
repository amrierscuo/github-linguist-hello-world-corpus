# #601 ReScript

Canonical entry `ReScript`, type `programming`, language_id `501875647`.

Compile ReScript with a local binding and Js.log, then run the genuine JavaScript.

## Toolchain and reproduction

Original BuckleScript ReScript/Reason compiler with standard library, BuckleScript 9.0.2 (Using OCaml: 4.06.1+BS ). Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Authentic BuckleScript/ReScript 9.0.2 with the OCaml library from the same distribution. Original bsconfig.json project.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
bsc -I /path/to/bs-platform/lib/ocaml -bs-package-name corpus-greeting -bs-package-output commonjs:. -o Hello.cmj Hello.res; node Hello.js
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The authentic .res frontend compiles to JS, run by Node. The test uses the Linux binary with the project cwd for bsconfig resolution.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://rescript-lang.org/docs/manual/v9.0.0/overview](https://rescript-lang.org/docs/manual/v9.0.0/overview)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.res` | [Hello.res](Hello.res), [Hello.res](variants/resi-1bac9c18/Hello.res) created; verification pending |
| `.resi` | [Hello.resi](variants/resi-1bac9c18/Hello.resi) created; verification pending |
