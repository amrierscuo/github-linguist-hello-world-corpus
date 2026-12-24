# #689 SurrealQL

## Verified on November 18, 2026

The original SurrealQL expression was evaluated by the native in-memory database engine and returned one exact greeting.

Run `surreal sql --endpoint memory --namespace corpus --database greeting --json < hello.surql`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `SurrealQL`, type `programming`, language_id `735141027`.

Evaluate a SurrealQL RETURN with string concatenation.

## Toolchain and reproduction

Required genuine surreal compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires the original SurrealDB CLI/engine compatible with the memory endpoint.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
surreal sql --endpoint memory --namespace corpus --database greeting < hello.surql
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original Query, local and without persistent records; unconfigured engine.

Remaining requirements:

- Required surreal toolchain and matching execution/format resources are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://surrealdb.com/docs/surrealql/statements/return](https://surrealdb.com/docs/surrealql/statements/return)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.surql` | [hello.surql](hello.surql) Syntax and behavior verified |

</details>
