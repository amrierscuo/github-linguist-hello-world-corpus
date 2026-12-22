# #301 IDL

## Verification status

Syntax: **verified** on December 22, 2026 with NV5's IDL extension for VS Code 7.0.0 (parser). Behavior: **pending**: NV5 IDL, the official toolchain, has not run this sample. The corpus counts only a language's official or reference toolchain as verification. The GDL 1.0.4 (GNU Data Language) run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted.

## Syntax check on December 22, 2026

The parser found the procedure hello and no syntax error. Its one notice, NO_COMPILE_OPT, says that a compile_opt statement is missing; the parser's own text calls the statement "not required" and the extension lists the code among those that do not stop IDL from compiling. Copies without END and with an extra parenthesis were both reported as NOT_CLOSED.

This is the parser NV5 ships in its editor extension, not the IDL compiler. The program was not run.

[Source of the parser](https://github.com/interactive-data-language/vscode-idl). [Commands, output and SHA-256](verification/native_20261222_idl_parser.json).

![Saved output of the IDL parser check](verification/native_20261222_idl_parser.png)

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

Superseded: see the verification status at the top.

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
| `.pro` | [hello.pro](hello.pro) syntax verified; behavior pending (unofficial reference run only) |
| `.dlm` | [hello.dlm](variants/dlm-86f10b11/hello.dlm) created; verification pending |

</details>
