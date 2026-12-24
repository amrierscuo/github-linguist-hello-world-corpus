# #681 Standard ML

Canonical entry `Standard ML`, type `programming`, language_id `357`.

Compile and run a Standard ML source with concatenation and print.

## Toolchain and reproduction

Original Poly/ML Standard ML compiler/interpreter, Poly/ML 5.7.1 Release. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Authentic Ubuntu Poly/ML 5.7.1, extracted under work.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
poly --script hello.sml
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Original compiler/interpreter, exact stdout and normal termination.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.polyml.org/documentation/](https://www.polyml.org/documentation/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ml` | [hello.ml](variants/ml-88c80c27/hello.ml) created; verification pending |
| `.fun` | [hello.fun](variants/fun-28c9c936/hello.fun) created; verification pending |
| `.sig` | [hello.sig](variants/sig-21be57d9/hello.sig) created; verification pending |
| `.sml` | [hello.sml](hello.sml), [main.sml](variants/sig-21be57d9/main.sml) created; verification pending |
