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

## Screenshot

![Screenshot of the TLA sample](verification/screenshot_20261224.png)

Complete state graph of the specification, written by the TLC model checker of the TLA+ tools 1.7.4 and drawn with Graphviz. The recorded test used a build of version 1.8.0 from October 2026, on Windows.

The image contains only a graph of this project's specification. The TLA+ tools are distributed under the MIT License. The image is excluded from the project's MIT License. [TLA+ tools](https://github.com/tlaplus/tlaplus), [Graphviz](https://graphviz.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/698.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784602), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://lamport.azurewebsites.net/tla/tools.html](https://lamport.azurewebsites.net/tla/tools.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tla` | [Hello.tla](Hello.tla) verified |
