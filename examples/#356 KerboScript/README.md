# #356 KerboScript

## Verified on December 12, 2026

Kerbal Space Program itself was not used. kOS.Safe.dll from the official kOS 1.6.0.1 release holds the KerboScript compiler and virtual CPU and does not reference Unity or KSP. A console harness that follows kOS.Safe.Test/Execution/BaseIntegrationTest.cs at tag 1.6.0.1 (its Config, Noop and Screen helpers taken verbatim) compiled the exact hello.ks, booted the CPU, ran one update and read the terminal buffer. The buffer held exactly one line, Hello, World!. The same script with name set to Kerbin printed Hello, Kerbin!, and removing the final period raised a KOSParseException.

Run: kosrun.exe <dir> hello.ks (harness in the evidence record, compiled with .NET Framework csc against kOS.Safe.dll 1.6.0.1).

[Checks, toolchain, harness source and SHA-256](verification/native_20261212_kos_safe_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `KerboScript`, type `programming`, language_id `59716426`.

Run a KerboScript program that concatenates a variable and prints the greeting on the kOS console.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires Kerbal Space Program with the kOS mod and an onboard CPU. Copy the file into the available volume. The program does not fly a vehicle or modify flight controls.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
In the kOS terminal of KSP: RUNPATH("hello.ks").
```

Expected result: The kOS console emits Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

SET/TO and PRINT with terminators are KerboScript source. The game/runtime is not available, so the flags remain pending.

Remaining requirements:

- Kerbal Space Program with the kOS mod/runtime is not available.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://ksp-kos.github.io/KOS/language/variables.html](https://ksp-kos.github.io/KOS/language/variables.html)
- [https://ksp-kos.github.io/KOS/language/flow.html](https://ksp-kos.github.io/KOS/language/flow.html)
- [https://github.com/KSP-KOS/KOS](https://github.com/KSP-KOS/KOS)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ks` | [hello.ks](hello.ks) created; verification pending |

</details>
