# #756 Visual Basic 6.0

## Verification status

Syntax and behavior: **pending**. Microsoft Visual Basic 6.0, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The VB6 Studio Web 0.6.0 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

The published compatible tool read the original VBP and BAS, compiled the project and invoked its declared Sub Main. The virtual machine passed the exact greeting to the headless MsgBox callback.

Run `node verify-vb6.mjs <VB6 Studio Web checkout file URL>`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile a Visual Basic 6 project and show the greeting with MsgBox.

Canonical type `programming`, language_id `679594952`.

Suggested toolchain: Microsoft Visual Basic 6 compiler/runtime.

From the example directory:

```sh
VB6.EXE /make hello.vbp
```

Expected result: project compiled; MsgBox window Hello, World!.

It is not replaced with VB.NET or VBScript.

Initial state: created; syntax and behavioral verification pending. Visual Basic 6 compiler unavailable.

Sources:

- [VB6 support](https://learn.microsoft.com/en-us/previous-versions/visualstudio/visual-basic-6/visual-basic-6-support-policy)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bas` | [hello.bas](hello.bas) created; verification pending (unofficial reference run only) |
| `.cls` | [hello.cls](variants/cls-699ea095/hello.cls) created; verification pending |
| `.ctl` | [hello.ctl](variants/ctl-04279ee3/hello.ctl) created; verification pending |
| `.Dsr` | [Wizard.Dsr](variants/dsr-56141c9c/Wizard.Dsr) third-party Apache OpenOffice designer (Apache-2.0); verification pending |
| `.frm` | [hello.frm](variants/frm-f409e81b/hello.frm) created; verification pending |

</details>
