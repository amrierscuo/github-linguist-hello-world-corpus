# #314 Inno Setup

## Verified on December 18, 2026 with Inno Setup 6.7.4

Inno Setup 6.7.4 (ISCC) compiled the unchanged `hello.iss` on Windows 11. The setup it produced showed a message box with the text Hello, World! and an OK button as soon as the wizard initialized; after OK the wizard opened and was closed with Exit Setup. Nothing was installed. [Evidence](verification/native_20261218_inno_setup_674.json), [screenshot](verification/native_20261218_inno_msgbox.png).

## Earlier run on November 19, 2026 (Inno Setup 6.2.2 ISCC with the Binary Refinery IFPS decoder, superseded)

The official compiler accepted the exact source. The independent decoder read the genuine compiled InitializeWizard bytecode and resolved the greeting argument and MsgBox call.

Run `ISCC /Qp hello.iss and the recorded compiled IFPS reader`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Show Hello, World! when it initializes the wizard of an Inno Setup installer.

## Toolchain

Inno Setup ISCC; version to be recorded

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
