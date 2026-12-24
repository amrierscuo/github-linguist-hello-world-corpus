# 0408: MAXScript: `.mcr`

## Latest recorded verification

**Syntax and behavior verified** for `.mcr`. 3ds Max 2027 evaluated the exact hello.mcr and macros.run "Corpus Examples" "CorpusGreeting" wrote exactly Hello, World! and CR LF to the Listener log. [Recorded evidence](../../verification/native_20261212_3dsmax_main.json).

Role: recordable MAXScript MacroScript, prints in the Listener only when executed.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Autodesk 3ds Max MAXScript runtime. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
3ds Max: evaluate hello.mcr; run the CorpusGreeting macro in a test environment
```

Expected result: Hello, World! in the Listener when the macro runs.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.mcr`: `65a32b61750d64c68133288fc281c3f15a852d8fc444334545b45abebeb3df04`

Primary sources:

- https://help.autodesk.com/view/MAXDEV/2024/ENU/?guid=GUID-6E21C768-7256-4500-AB1F-B144F492F055
- https://help.autodesk.com/view/MAXDEV/2026/ENU/
