# #536 PigLatin

## Verified on November 18, 2026

Apache Pig executed the original Pig Latin pipeline on the unchanged input TSV. The original DUMP produced the exact tuple.

Run `pig -x local hello.pig`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `PigLatin`, type `programming`, language_id `286`.

Load a local TSV and turn World into a PigLatin record with the greeting.

## Toolchain and reproduction

Required genuine compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires Apache Pig 0.17.0 and a compatible Java/Hadoop runtime for local execution.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
pig -x local hello.pig
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original LOAD, FOREACH GENERATE and CONCAT. DUMP must show (Hello, World!); local toolchain not configured.

Remaining requirements:

- Required pig compiler/interpreter and matching host libraries are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://pig.apache.org/docs/r0.17.0/basic.html](https://pig.apache.org/docs/r0.17.0/basic.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pig` | [hello.pig](hello.pig) Syntax and behavior verified |

</details>
