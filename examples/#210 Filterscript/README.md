# #210 Filterscript

## Verification status

Syntax and behavior: **verified** on December 27, 2026 with Android's RenderScript compiler and Android 11 in the Android emulator.

## Official run on December 27, 2026

Android's own compiler turned the unchanged kernel into bitcode. A small app, written for the check, ran the kernel on Android 11 over thirteen bytes and showed them as text. The app wrote to the system log:

```text
I/Greeting: Hello, World!
```

The compiler refused a copy without a semicolon: expected ';' after return statement. It also refused a copy with a pointer: Pointers are forbidden in Filterscript. The run was on a GitHub-hosted Ubuntu 24.04 runner. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956363), [check script](../../tools/official/210.sh) and [commands, output and SHA-256](verification/native_20261227_official.json).

Limits:

- A kernel cannot run alone. The app of the check (`tools/official/210.sh`) creates the thirteen bytes, calls the kernel and shows the result. It adds nothing to the kernel.
- Android compiled the bitcode again on the device, for its x86_64 processor.
- The emulator and the Android image were installed under the license of the Android SDK that GitHub's runner had already accepted.

![An Android screen with Hello, World! in large gray letters under the title bar of the app](verification/native_20261227_official.png)

Complete screen of Android 11 in the Android emulator. The app of the check shows as text the thirteen bytes that the kernel of the sample returned.

Android, © The Android Open Source Project, Apache License 2.0. The image is excluded from the project's MIT License.

## Earlier run on November 18, 2026

An older build of the same compiler compiled the kernel, and its code ran on Linux inside a test program, not on Android. [Evidence](verification/native_20261118_wave736_main.json), [earlier evidence](verification/native.json).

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.fs` | [hello.fs](hello.fs) Syntax and behavior verified |
