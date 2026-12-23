# #613 RenderScript

## Verified on November 18, 2026

The authentic Android frontend compiled the original source. Its emitted function executed with a recorded headless fixture and produced the exact greeting data.

Run `llvm-rs-cc -I <AOSP RS headers> -target-api 23 -o obj -d obj hello.rs; compile emitted bitcode; link and run the recorded host`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `RenderScript`, type `programming`, language_id `323`.

Write greetings via rsDebug in a kernel/script Android RenderScript.

## Toolchain and reproduction

Required genuine llvm-rs-cc compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires historical toolchain Android RenderScript and rs_debug.rsh, Java package org.corpus.greeting.

Comando/procedura from the directory of the example, unless explicit indications:

```text
llvm-rs-cc -I /path/to/renderscript/include -o build hello.rs; caricare il relativo ScriptC_hello ed eseguire invoke_hello in un progetto Android compatibile.
```

Expected result: Hello, World! in output or compliant data, according to the scope described.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original source with pragma version/java package and a hello function. Historical toolchain and Android runtime not configured.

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
