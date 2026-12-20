# #614 Rez

## Verification status

Syntax and behavior: **pending**. Apple's Rez is still part of Xcode, so on 2026-12-18 it ran the earlier version of `hello.r` on a GitHub-hosted macOS 15.8.3 runner with Xcode 16.4. It stopped at the first line, `#include "Types.r"`: Xcode no longer ships Types.r, the MPW header that declares classic resource types such as `'TEXT'`. None of the runner's Xcode versions (16.0 to 26.3) or Command Line Tools SDKs has it; their Rez headers are Carbon.r, CoreServices.r, CarbonCore.r and MacTypes.r. A probe, not counted, that pointed Types.r at Apple's Carbon.r failed with "Can't find the declaration for the resource type 'TEXT'". On 2026-12-20 `hello.r` was changed to declare the `'TEXT'` type itself, so it no longer needs Types.r; that version has not been run yet. The Retro68 Rez run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted. [Workflow run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50389154191) from [verify-official.yml](../../.github/workflows/verify-official.yml). [Attempt log](verification/native_20261218_rez_xcode_attempt.json).

## Reference run on November 18, 2026 (unofficial, not counted)

The published compatible Rez compiler processed the unchanged original source and its resource file contains the named resource type and exact greeting bytes.

Run `Rez -I. hello.r -o hello.rsrc.bin with the recorded TEXT resource definition`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voce canonica `Rez`, tipo `programming`, language_id `498022874`.

Fill out an original Mac Rez TEXT resource with greeting in the payload.

## Toolchain and reproduction

Required genuine Rez compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires Apple Rez/DeRez and Types.r template of SDK Mac compatible.

Comando/procedura from the directory of the example, unless explicit indications:

```text
Rez -i /path/to/MacSDK/RezHeaders hello.r -o build/hello.rsrc; DeRez -only TEXT build/hello.rsrc
```

Expected result: Hello, World! in output or compliant data, according to the scope described.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Resource id 128 e payload originali; toolchain Apple assente.

Remaining requirements:

- Required Rez compiler/runtime and matching host resources are not available/configured.

Log reale: [native.json](verification/native.json), con comandi, versioni, exit code,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the sun
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://developer.apple.com/library/archive/documentation/DeveloperTools/Conceptual/Cpp/Resources/Resources.html](https://developer.apple.com/library/archive/documentation/DeveloperTools/Conceptual/Cpp/Resources/Resources.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.r` | [hello.r](hello.r) created; verification pending (unofficial reference run only) |

</details>
