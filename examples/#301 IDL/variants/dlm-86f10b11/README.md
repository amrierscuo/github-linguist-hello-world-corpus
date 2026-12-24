# 0301: IDL: `.dlm`

Role: IDL Dynamically Loadable Module descriptor: name, version and routine declaration; not .pro code.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Proprietary NV5 Geospatial IDL; version to be recorded. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
IDL with SDK: compile a library that exports IDL_Load and CORPUS_HELLO; set !DLM_PATH and DLM_LOAD, "corpus_hello"
```

Expected result: IDL registers the described module; a future native routine prints Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.
- The shared library and the owner SDK IDL are not available; the descriptor only does not implement the routine.

SHA-256 of variant files:

- `hello.dlm`: `e9f8b8157912ff4e4ebd03da09de88c3663d463d6cf61aad64bf48cd06ffd680`

Primary sources:

- https://www.nv5geospatialsoftware.com/docs/DLM.html
- https://www.nv5geospatialsoftware.com/docs/PRINT.html
- https://www.nv5geospatialsoftware.com/docs/Defining_Procedures.html
