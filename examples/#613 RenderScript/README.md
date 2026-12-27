# #613 RenderScript

## Verification status

Syntax and behavior: **verified** on December 27, 2026 with Android's RenderScript compiler and Android 11 in the Android emulator.

## Official run on December 27, 2026

Android's own compiler turned the unchanged script into bitcode. A small app, written for the check, called its function `hello` on Android 11. RenderScript wrote to the system log:

```text
D/RenderScript: Hello, World! 0  0x0
```

The compiler refused a copy without a semicolon: expected ';' after expression. The run was on a GitHub-hosted Ubuntu 24.04 runner. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956395), [check script](../../tools/official/613.sh) and [commands, output and SHA-256](verification/native_20261227_official.json).

Limits:

- `rsDebug` always writes a value after the text: here the number 0, in decimal and in hexadecimal.
- A script cannot run alone. The app of the check (`tools/official/613.sh`) only creates the RenderScript context and calls `hello`.
- The emulator and the Android image were installed under the license of the Android SDK that GitHub's runner had already accepted.

## Earlier run on November 18, 2026

An older build of the same compiler compiled the script, and its code ran on Linux inside a test program, not on Android. [Evidence](verification/native_20261118_wave736_main.json), [earlier evidence](verification/native.json).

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rs` | [hello.rs](hello.rs), [main.rs](variants/rsh-e00ceaaf/main.rs) created; verification pending |
| `.rsh` | [hello.rsh](variants/rsh-e00ceaaf/hello.rsh) created; verification pending |
