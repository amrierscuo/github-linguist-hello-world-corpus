# #614 Rez

## Verified on December 20, 2026 with Apple's Rez

Rez from Xcode 16.4 compiled the unchanged `hello.r` on a GitHub-hosted macOS 15.8.3 runner. DeRez then showed one resource, `'TEXT' (128)`, whose 13 bytes are exactly `Hello, World!`. A copy without the type declaration was rejected. [Evidence](verification/native_20261220_rez_xcode.json) and [public run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50661570738).

The sample declares the `'TEXT'` type itself. Until 2026-12-20 it included `Types.r`, an MPW header that current Xcode no longer ships, so Apple's Rez stopped at the first line. [Earlier attempt](verification/native_20261218_rez_xcode_attempt.json).

Run `Rez -useDF -o hello.rsrc hello.r`, then `DeRez -useDF hello.rsrc`.

## Earlier run on November 18, 2026 (Retro68 Rez, unofficial, superseded)

The published compatible Rez compiler processed the earlier source, which included `Types.r`, and its resource file contains the named resource type and exact greeting bytes.

Run `Rez -I. hello.r -o hello.rsrc.bin with the recorded TEXT resource definition`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Rez`, type `programming`, language_id `498022874`.

Compile an original Mac Rez TEXT resource with the greeting in the payload.

## Toolchain and reproduction

Apple Rez and DeRez, part of Xcode. Environment of the earlier tests: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires Apple Rez/DeRez and the Types.r template of a compatible Mac SDK.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
Rez -i /path/to/MacSDK/RezHeaders hello.r -o build/hello.rsrc; DeRez -only TEXT build/hello.rsrc
```

Expected result: Hello, World! in output or compliant data, according to the scope described.

## Status and evidence

Artifact **created**; syntax and behavior **verified** on 2026-12-20 (see the top of this page).

Resource id 128 and its payload are original.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://developer.apple.com/library/archive/documentation/DeveloperTools/Conceptual/Cpp/Resources/Resources.html](https://developer.apple.com/library/archive/documentation/DeveloperTools/Conceptual/Cpp/Resources/Resources.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.r` | [hello.r](hello.r) syntax and behavior verified |

</details>
