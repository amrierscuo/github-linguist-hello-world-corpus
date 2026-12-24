# #529 Pascal

Canonical entry `Pascal`, type `programming`, language_id `281`.

Compile and run a Pascal program with WriteLn.

## Toolchain and reproduction

Genuine Free Pascal compiler, 3.2.2. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Free Pascal 3.2.2; compiler and RTL units extracted under work.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
fpc -FEbuild -FUbuild hello.pas; build/hello
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The genuine compiler generates a native program that prints exactly the greeting.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.freepascal.org/docs.html](https://www.freepascal.org/docs.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pas` | [hello.pas](hello.pas), [driver.pas](variants/inc-dd126fb7/driver.pas) created; verification pending |
| `.dfm` | [hello.dfm](variants/dfm-e05beb09/hello.dfm) created; verification pending |
| `.dpr` | [hello.dpr](variants/dpr-30850e89/hello.dpr) created; verification pending |
| `.inc` | [hello.inc](variants/inc-dd126fb7/hello.inc) created; verification pending |
| `.lpr` | [hello.lpr](variants/lpr-3e546050/hello.lpr) created; verification pending |
| `.pascal` | [hello.pascal](variants/pascal-539d0d7d/hello.pascal) created; verification pending |
| `.pp` | [hello.pp](variants/pp-60aacc63/hello.pp) created; verification pending |
