# #524 Pan

Canonical entry `Pan`, type `programming`, language_id `276`.

Compile a Pan object template and obtain a JSON configuration with message.

## Toolchain and reproduction

Official Quattor Pan compiler, pan compiler version: 10.8. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Quattor Pan 10.8. The fat JAR has Main-Class Compiler, which only prints the version; the real CLI is pan_compiler, used in the test.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
java -cp /path/to/panc-10.8.jar org.quattor.pan.pan_compiler --formats json --output-dir build greeting.pan
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The authentic compiler generates greeting.json with the exact message Hello, World!.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://quattor-pan.readthedocs.io/en/latest/pan-book/pan-book.html](https://quattor-pan.readthedocs.io/en/latest/pan-book/pan-book.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pan` | [greeting.pan](greeting.pan) verified |
