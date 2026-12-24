# #537 Pike

Canonical entry `Pike`, type `programming`, language_id `287`.

Execute a Pike main that formats and writes the greeting.

## Toolchain and reproduction

Genuine Pike language interpreter — Pike v8.0 release 1738 Copyright © 1994-2022 Linköping University; Pike comes with ABSOLUTELY NO WARRANTY; This is free software and you are; welcome to redistribute it under certain conditions; read the files; COPYING and COPYRIGHT in the Pike distribution for more details.. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Authentic Pike 8.0 release 1738. The relocated distribution uses PIKE_MODULE_PATH, PIKE_INCLUDE_PATH and -m master.pike, all recorded in the log.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
pike hello.pike
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The original runtime reads and executes main; exact stdout.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://pike.lysator.liu.se/docs/man/](https://pike.lysator.liu.se/docs/man/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pike` | [hello.pike](hello.pike), [driver.pike](variants/pmod-c6f9853d/driver.pike) created; verification pending |
| `.pmod` | [hello.pmod](variants/pmod-c6f9853d/hello.pmod) created; verification pending |
