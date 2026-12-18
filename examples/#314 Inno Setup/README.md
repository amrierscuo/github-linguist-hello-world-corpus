# #314 Inno Setup

## Verification status

Syntax: **verified** with Inno Setup 6.2.2 ISCC ([evidence](verification/native_20261119_wave800_main.json)). Behavior: **pending**: the compiled setup run on Windows, the official runtime, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The behavior check recorded below used the Binary Refinery IFPS decoder, which is not the official runtime, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Run on November 19, 2026 (syntax counted; behavior check unofficial, not counted)

The official compiler accepted the exact source. The independent decoder read the genuine compiled InitializeWizard bytecode and resolved the greeting argument and MsgBox call.

Run `ISCC /Qp hello.iss and the recorded compiled IFPS reader`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Show Hello, World! when it initializes the wizard of an Inno Setup installer.

## Toolchain

Inno Setup ISCC; versione da registrare

## Commands and procedure

ISCC /O "build" hello.iss; start build/hello-world-setup.exe in test environment and check the MsgBox

## Expected result

Accepted compilation; MsgBox of InitializeWizard contains greetings.

## Status

Syntax and behavioral verification pending.

The Pascal procedure is an original callback of Inno Setup. There are no files to install; the GUI test remains to be done in a dedicated environment. No installer has been launched.

Remaining requirements:
- ISCC not present; compilation script and callback wizard not executed.

## Primary sources

- [https://jrsoftware.org/ishelp/topic_setupsection.htm](https://jrsoftware.org/ishelp/topic_setupsection.htm)
- [https://jrsoftware.org/ishelp/topic_scriptevents.htm](https://jrsoftware.org/ishelp/topic_scriptevents.htm)
- [https://jrsoftware.org/ishelp/topic_isxfunc_msgbox.htm](https://jrsoftware.org/ishelp/topic_isxfunc_msgbox.htm)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.iss` | [hello.iss](hello.iss), [driver.iss](variants/isl-41200207/driver.iss) created; verification pending |
| `.isl` | [hello.isl](variants/isl-41200207/hello.isl) created; verification pending |

</details>
