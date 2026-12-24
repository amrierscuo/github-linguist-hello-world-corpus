# #525 Papyrus

## Verification status

Syntax and behavior: **pending**. The Papyrus compiler of Bethesda's Creation Kit, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The Caprica 0.3.0 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 19, 2026 (unofficial, not counted)

The compatible native compiler compiled the unchanged event. Decompilation of the actual PEX verified that OnInit passes the exact greeting to the native Debug.Trace call.

Run `Compile CorpusGreeting.psc with Caprica and the recorded host declarations, then inspect the resulting PEX with Champollion`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Papyrus`, type `programming`, language_id `277`.

Greeting in the Papyrus log when an original quest receives OnInit.

## Toolchain and reproduction

Required genuine compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires the Creation Kit Papyrus compiler, the standard Quest/Debug scripts and the Skyrim runtime with logging active.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
PapyrusCompiler CorpusGreeting.psc -f=TESV_Papyrus_Flags.flg -i=/path/to/SkyrimScripts -o=build; attach to a test quest and trigger OnInit in the local game.
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original source; compiler and host runtime not available. The event and the Debug.Trace call are executable in their host.

Remaining requirements:

- Required PapyrusCompiler compiler/interpreter and matching host libraries are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://ck.uesp.net/wiki/Trace_-_Debug](https://ck.uesp.net/wiki/Trace_-_Debug)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.psc` | [CorpusGreeting.psc](CorpusGreeting.psc) created; verification pending (unofficial reference run only) |

</details>
