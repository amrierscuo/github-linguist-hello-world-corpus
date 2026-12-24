# #774 Witcher Script

## Verification status

Syntax and behavior: **pending**. The Witcher 3 script compiler (game or REDkit), the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The a tree-sitter WitcherScript grammar with a probe run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 19, 2026 (unofficial, not counted)

The compatible native AST parser recognized the unchanged, parameterless callable. The semantic probe resolved the single reachable return and evaluated its string literal against the declared type, yielding the exact greeting.

Run `cargo run --quiet (recorded exact upstream parser dependency)`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Witcher Script`, type `programming`, language_id `686821385`.

Original WitcherScript global function CorpusGreeting() that returns `Hello, World!` as a string.

## Toolchain and reproduction

CD Projekt RED WitcherScript compiler / REDkit, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

You need the WitcherScript compiler of the game or REDkit, with a compatible version. The manufacturer's guide describes global functions, types and compile environment.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
In REDkit / The Witcher 3: add hello.ws to a test mod under content/scripts; compile the scripts; invoke CorpusGreeting() from a debug harness and compare the result.
```

Expected result: Compilation successful and CorpusGreeting() equal to Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Proprietary environment absent: the function is created, but no generic or read-only parser is used to mark positive verifications.

Remaining requirements:

- WitcherScript compiler/runtime and REDkit absent.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://cdprojektred.atlassian.net/wiki/spaces/W3REDkit/pages/36306960/WitcherScript](https://cdprojektred.atlassian.net/wiki/spaces/W3REDkit/pages/36306960/WitcherScript)
- [https://cdprojektred.atlassian.net/wiki/spaces/W3REDkit/pages/36307090/WS+Language+Guide](https://cdprojektred.atlassian.net/wiki/spaces/W3REDkit/pages/36307090/WS+Language+Guide)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ws` | [hello.ws](hello.ws) created; verification pending (unofficial reference run only) |

</details>
