# #613 RenderScript

## Verified on November 18, 2026

The authentic Android frontend compiled the original source. Its emitted function executed with a recorded headless fixture and produced the exact greeting data.

Run `llvm-rs-cc -I <AOSP RS headers> -target-api 23 -o obj -d obj hello.rs; compile emitted bitcode; link and run the recorded host`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `RenderScript`, type `programming`, language_id `323`.

Write the greeting via rsDebug in an Android RenderScript kernel/script.

## Toolchain and reproduction

Required genuine llvm-rs-cc compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires the historical Android RenderScript toolchain and rs_debug.rsh, Java package org.corpus.greeting.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
llvm-rs-cc -I /path/to/renderscript/include -o build hello.rs; load the corresponding ScriptC_hello and run invoke_hello in a compatible Android project.
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original source with pragma version/Java package and a hello function. Historical toolchain and Android runtime not configured.

Remaining requirements:

- Required llvm-rs-cc compiler/runtime and matching host resources are not available/configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://developer.android.com/guide/topics/renderscript/reference/rs_debug](https://developer.android.com/guide/topics/renderscript/reference/rs_debug)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rs` | [hello.rs](hello.rs), [main.rs](variants/rsh-e00ceaaf/main.rs) created; verification pending |
| `.rsh` | [hello.rsh](variants/rsh-e00ceaaf/hello.rsh) created; verification pending |

</details>
