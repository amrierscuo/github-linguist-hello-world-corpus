# #210 Filterscript

## Verified on November 18, 2026

The authentic Android frontend compiled the original source. Its emitted function executed with a recorded headless fixture and produced the exact greeting data.

Run `llvm-rs-cc -I <AOSP RS headers> -target-api 23 -o obj -d obj hello.fs; compile emitted bitcode; link and run the recorded host`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Filterscript`, type `programming`, language_id `112`.

Describe an Android FilterScript kernel that writes the ASCII character corresponding to each index of a U8 allocation of thirteen items.

## Toolchain and reproduction

Required authentic toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64**.

Requires a historical Android toolchain with llvm-rs-cc and a compatible RenderScript/FilterScript runtime. RenderScript is deprecated; the current toolchain here is not configured.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
Android project with historical SDK/Build Tools that support FilterScript: compile hello.fs; invoke ScriptC_hello.forEach_root on a U8 allocation of length 13 and copy its bytes on the Java side
```

Expected result: Kernel compiled; reconstructed allocation equal to Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The root kernel returns real ASCII values for x=0..12. It is not compiled as plain C to attest FilterScript; that check would ignore language restrictions and runtime.

Remaining requirements:

- Historical Android FilterScript compiler/SDK runtime and compatible device/emulator are unavailable.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://developer.android.com/guide/topics/renderscript/compute](https://developer.android.com/guide/topics/renderscript/compute)
- [https://source.android.com/docs/core/architecture/graphics/renderscript](https://source.android.com/docs/core/architecture/graphics/renderscript)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.fs` | [hello.fs](hello.fs) Syntax and behavior verified |

</details>
