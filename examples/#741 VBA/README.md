# #741 VBA

## Verified on December 18, 2026 with Excel's VBA editor

The VBA 7.1 editor of Microsoft Excel for Microsoft 365 (EXCEL.EXE 16.0.20625.20232, VBE7.DLL 7.01.1164) imported the unchanged `hello.bas` with File > Import File on Windows 11. Running `HelloWorld` from the Immediate window printed Hello, World! there. [Evidence](verification/native_20261218_excel_vbe_hello_bas.json), [screenshot](verification/native_20261218_excel_vbe_immediate.png).

## Earlier run on November 18, 2026 (VBScript cscript.exe with a Debug fixture, unofficial, superseded)

The Microsoft VBScript interpreter executed the unchanged VBA routine in the shared language subset. A console fixture for the VBA Debug object received the exact Debug.Print argument.

Run `cscript.exe //B //Nologo program.vbs`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Run a macro VBA and write greetings in the Immediate Window.

Canonical type `programming`, language_id `399230729`.

Suggested toolchain: Microsoft Office VBA host.

From the example directory:

```sh
Importare hello.bas, eseguire HelloWorld e leggere la Immediate Window.
```

Expected result: Hello, World! in the immediate window.

Requires a VBA host; the code does not automate user documents.

Stato iniziale: creato; sintassi e semantica in attesa. Host VBA di prova non predisposto.

Sources:

- [VBA Debug.Print](https://learn.microsoft.com/en-us/office/vba/language/reference/user-interface-help/print-method)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bas` | [hello.bas](hello.bas) Syntax and behavior verified |
| `.cls` | [hello.cls](variants/cls-699ea095/hello.cls) Syntax and behavior verified |
| `.frm` | [HelloForm.frm](variants/frm-f409e81b/HelloForm.frm) Syntax and behavior verified |
| `.vba` | [hello.vba](variants/vba-e8141d49/hello.vba) created; verification pending |

</details>
