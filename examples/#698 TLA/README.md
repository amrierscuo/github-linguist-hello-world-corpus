# #698 TLA

Canonical entry `TLA`, type `programming`, language_id `364`.

Verify a finite TLA+ model with an initial greeting and an exact invariant.

## Toolchain and reproduction

Original TLA+ SANY parser and TLC finite-state model checker, TLA+ tools release 1.8.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official TLA+ tools1.8.0, SANY and TLC.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
java -cp /path/to/tla2tools.jar tla2sany.SANY Hello.tla; java -cp /path/to/tla2tools.jar tlc2.TLC -cleanup -metadir build/states -config Hello.cfg Hello.tla
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

SANY accepts the module; TLC does the PrintT print of the value and completes model checking with 1 distinct state and the invariant without violations.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://lamport.azurewebsites.net/tla/tools.html](https://lamport.azurewebsites.net/tla/tools.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tla` | [Hello.tla](Hello.tla) verified |
