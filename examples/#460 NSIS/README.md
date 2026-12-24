# #460 NSIS

## Verified on December 18, 2026 with NSIS 3.11

makensis 3.11 compiled the unchanged `hello.nsi`. The installer it produced, run on Windows 11, showed a message box with the text Hello, World! and an OK button, and quit after OK. [Evidence](verification/native_20261218_nsis311.json), [screenshot](verification/native_20261218_nsis_msgbox.png).

## Earlier run on November 19, 2026 (makensis 3.09 build with a 7-Zip decompile, superseded)

The released compiler built the unchanged installer script. The independently decoded VM section has the message instruction with its exact string and MB_OK flag followed by Quit. Scope is generated installer behavior at the instruction level.

Run `makensis hello.nsi && 7zz x -so HelloInstaller.exe '[NSIS].nsi'`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `NSIS`, type `programming`, language_id `242`.

Compile an original NSIS installer whose Section shows the greeting and exits.

## Toolchain and reproduction

Official NSIS script compiler and native Windows installer generator, v3.09-4. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Genuine NSIS 3.09-4 with distribution stubs; compiler with build cwd to leave the EXE out of the corpus.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
makensis -NOCD hello.nsi
```

Expected result: Compilation exit 0, installer produced; a future UI would show Hello, World!.

## Status and evidence

Artifact **created**; syntax **verified**; behavioral verification **pending**.

The genuine compiler produces a Windows installer, SHA in the log. For the agreed scope it is not executed or installed; behavior pending.

Remaining requirements:

- Installer script compiled; installer execution is intentionally not performed in this verification scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://nsis.sourceforge.io/Docs/Chapter4.html](https://nsis.sourceforge.io/Docs/Chapter4.html)
- [https://nsis.sourceforge.io/Docs/](https://nsis.sourceforge.io/Docs/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.nsi` | [hello.nsi](hello.nsi), [driver.nsi](variants/nsh-90f0ff9b/driver.nsi) created; verification pending |
| `.nsh` | [hello.nsh](variants/nsh-90f0ff9b/hello.nsh) created; verification pending |

</details>
