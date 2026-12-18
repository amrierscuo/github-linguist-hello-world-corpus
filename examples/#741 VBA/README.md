# #741 VBA

## Verification status

Syntax and behavior: **pending**. Microsoft Office VBA, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The VBScript (cscript.exe) with a Debug fixture run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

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
| `.bas` | [hello.bas](hello.bas) created; verification pending (unofficial reference run only) |
| `.cls` | [hello.cls](variants/cls-699ea095/hello.cls) Syntax and behavior verified
| `.frm` | [HelloForm.frm](variants/frm-f409e81b/HelloForm.frm) Syntax and behavior verified
| `.vba` | [hello.vba](variants/vba-e8141d49/hello.vba) created; verification pending |

</details>
