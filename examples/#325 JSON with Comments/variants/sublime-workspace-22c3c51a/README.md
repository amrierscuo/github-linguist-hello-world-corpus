# 0325: JSON with Comments: `.sublime-workspace`

Role: JSONC data of the canonical language; not an original Sublime state/session serialization.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Node.js 22.20.0 + jsonc-parser 3.3.1. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
Original JSONC parser on the file hello.sublime-workspace
```

Expected result: Data greeting Hello, World!; Sublime application schema not verified.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The language parser accepted the file; the application-specific schema, loader and semantics remain unverified.
- The schema/version of the editor status is unknown; this fixture should not be imported as the editor’s session or cache.

SHA-256 of variant files:

- `hello.sublime-workspace`: `a6b0590ded57cdec36711b0e2419126863803a761388ceccacb1dcadcb650ac0`

Primary sources:

- https://github.com/microsoft/node-jsonc-parser
- https://www.sublimetext.com/docs/projects.html

Additional test actually performed:

Microsoft jsonc-parser performed actual JSONC parsing; the VS Code and Sublime application structures were not loaded.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: 3.3.1
