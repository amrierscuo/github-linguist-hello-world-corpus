# #614 Rez

## Verification status

Syntax and behavior: **pending**. Apple Rez (Xcode or MPW), the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The Retro68 Rez run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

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
