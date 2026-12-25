# #314 Inno Setup

## Verified on December 18, 2026 with Inno Setup 6.7.4

Inno Setup 6.7.4 (ISCC) compiled the unchanged `hello.iss` on Windows 11. The setup it produced showed a message box with the text Hello, World! and an OK button as soon as the wizard initialized; after OK the wizard opened and was closed with Exit Setup. Nothing was installed. [Evidence, with the text of the box](verification/native_20261218_inno_setup_674.json).

## Screenshot

![Screenshot of the Inno Setup sample](verification/screenshot_20261224.png)

Complete message box of the setup program that Inno Setup 6.7.4 made from the sample. Wine 9.0 ran it on Linux and drew the window, at double size, so this is not a Windows window. The recorded test ran the setup program on Windows 11.

Wine, © the Wine project authors, GNU LGPL 2.1 or later. The image is under the same license. Inno Setup is by Jordan Russell and Martijn Laan. The image is excluded from the project's MIT License. [GNU LGPL 2.1](../../site/screenshots/licenses/LGPL-2.1.txt), [Inno Setup](https://jrsoftware.org/isinfo.php), [Source of Wine 9.0](https://gitlab.winehq.org/wine/wine/-/tree/wine-9.0).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/314.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507334), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Earlier run on November 19, 2026 (Inno Setup 6.2.2 ISCC with the Binary Refinery IFPS decoder, superseded)

The official compiler accepted the exact source. The independent decoder read the genuine compiled InitializeWizard bytecode and resolved the greeting argument and MsgBox call.

Run `ISCC /Qp hello.iss and the recorded compiled IFPS reader`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Show Hello, World! when the wizard of an Inno Setup installer initializes.

## Toolchain

Inno Setup ISCC; version to be recorded

## Commands and procedure

ISCC /O "build" hello.iss; start build/hello-world-setup.exe in a test environment and check the MsgBox

## Expected result

Compilation accepted; MsgBox of InitializeWizard contains the greeting.

## Status

Syntax and behavior verification pending.

The Pascal procedure is an original callback of Inno Setup. There are no files to install; the GUI test remains to be done in a dedicated environment. No installer has been launched.

Remaining requirements:
- ISCC not present; script compilation and wizard callback not executed.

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
