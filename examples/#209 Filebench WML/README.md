# #209 Filebench WML

## Verified on November 18, 2026

The official Filebench WML interpreter ran the original echo input and emitted the exact greeting.

Run `filebench -f hello.f`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Filebench WML`, type `programming`, language_id `111`.

Use the echo command of the Filebench Workload Model Language to emit the greeting, without an I/O workload.

## Toolchain and reproduction

Required authentic toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64**.

The example does not create data files or worker processes and does not change system parameters.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
filebench -f hello.f
```

Expected result: WML file accepted; Filebench output containing Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Greeting is an argument of the WML echo command; proof from the real parser/runtime is missing.

Remaining requirements:

- Filebench WML parser/runtime is unavailable.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/filebench/filebench/wiki/Workload-model-language](https://github.com/filebench/filebench/wiki/Workload-model-language)
- [https://github.com/filebench/filebench](https://github.com/filebench/filebench)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.f` | [hello.f](hello.f) Syntax and behavior verified |

</details>
