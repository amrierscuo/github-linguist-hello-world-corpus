# #205 Fancy

## Verified on November 19, 2026

The historical Fancy interpreter parsed and executed the exact source and its println call produced the greeting.

Run `configure; make; fancy hello.fy`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Fancy`, type `programming`, language_id `109`.

Send println to a Fancy string containing the greeting.

## Toolchain and reproduction

Required authentic toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64**.

Requires the original Fancy compiler/runtime and the compatible Rubinius VM. No manual translation into Ruby is used as proof.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
fancy hello.fy
```

Expected result: One line Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The message-sending syntax follows the bakkdoor/fancy project. The runtime is not available.

Remaining requirements:

- Fancy and its required Rubinius VM are unavailable.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/bakkdoor/fancy](https://github.com/bakkdoor/fancy)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.fy` | [hello.fy](hello.fy), [greeting.fy](variants/ext-fancypack-2e66616e63797061636b/greeting.fy) created; verification pending |
| `.fancypack` | [hello.fancypack](variants/ext-fancypack-2e66616e63797061636b/hello.fancypack) created; verification pending |

</details>
