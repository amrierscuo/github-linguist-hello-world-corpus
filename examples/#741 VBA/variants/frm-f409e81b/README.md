# 0741: VBA: `.frm`

## Latest recorded verification

**Syntax and behavior verified** for `.frm`. HelloForm.frm and HelloForm.frx were produced by Excel's VBA editor: a UserForm named HelloForm with caption Greeting, a label named GreetingLabel, and an Initialize handler that sets the label to Hello, World!. The pair was exported with VBComponent.Export, imported into a new workbook, and a harness function ran Load HelloForm and read the label: it returned exactly Hello, World! with form caption Greeting. A copy whose handler set Hello World returned Hello World, so the check depends on the exported code. [Recorded evidence](../../verification/native_20261212_excel_frm_cls.json).

Files: [HelloForm.frm](HelloForm.frm) and its binary form stream [HelloForm.frx](HelloForm.frx), both written by the VBA editor.

Check: In the VBA editor: File > Import HelloForm.frm (with HelloForm.frx), then Load HelloForm and read HelloForm.GreetingLabel.Caption.

<details>
<summary>Earlier status</summary>

Canon suffix .frm of VBA language.

Provenience: original example written for the role of this suffix.

Control provided, from the folder of the variant:

```text
Nessun comando eseguito; occorre il generatore/importatore descritto nelle fonti.
```

Expected result: a genuine artifact esportato/generato from its original tool.

Status: blocked; no simulated artifact; syntax and behavior not verified.

Un UserForm VBA esportato normalmente richiede il corrispondente stream binario .frx/OleObjectBlob generato da Office. Non viene inventato quel payload.

Primary sources:

- [https://learn.microsoft.com/en-us/office/vba/language/reference/user-interface-help/userform-object](https://learn.microsoft.com/en-us/office/vba/language/reference/user-interface-help/userform-object)

</details>
