# #301 IDL

## Verification status

Syntax and behavior: **pending**. NV5 IDL, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The GDL 1.0.4 (GNU Data Language) run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

GNU Data Language compiled the original IDL syntax and invoked the original hello procedure, which emitted the exact greeting.

Run `gdl -quiet check.gdl (.compile hello.pro, hello, exit)`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Print Hello, World! with PRINT in a IDL procedure.

## Toolchain

NV5 Geospatial IDL proprietario; versione da registrare

## Commands and procedure

IDL> .compile hello.pro
IDL> hello

## Expected result

IDL console: Hello, World! plus newline.

## Status

Syntax and behavioral verification pending.

IDL is Interactive Data Language, identified by the .pro extension of the baseline. The procedure is not CORBA IDL. PRINT and syntax are documented by the vendor.

Remaining requirements:
- Runtime NV5 IDL/licenza unavailable; compilazione ed esecuzione pending.

## Primary sources

- [https://www.nv5geospatialsoftware.com/docs/PRINT.html](https://www.nv5geospatialsoftware.com/docs/PRINT.html)
- [https://www.nv5geospatialsoftware.com/docs/Defining_Procedures.html](https://www.nv5geospatialsoftware.com/docs/Defining_Procedures.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pro` | [hello.pro](hello.pro) created; verification pending (unofficial reference run only) |
| `.dlm` | [hello.dlm](variants/dlm-86f10b11/hello.dlm) created; verification pending |

</details>
