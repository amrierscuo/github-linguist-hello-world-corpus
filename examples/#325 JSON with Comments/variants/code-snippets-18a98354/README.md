# 0325: JSON with Comments: `.code-snippets`

Role: Snippet global VS Code with greeting body.

Origin: Original source written for the specific role of the variant, using the mentioned documentation.

Required toolchain: Node.js 22.20.0 + jsonc-parser 3.3.1. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, by the directory of the variant:

```text
Open/interpret with VS Code or Sublime Text according to the role; the file is only a fixture and is not installed in the user preferences.
```

Expected result: Recognized configuration; insertion/name of the greeting according to the role. For the theme: color rule, no emission of greeting.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The language parser accepted the file; the application-specific schema, loader and semantics remain unverified.

SHA-256 of variant files:

- `hello.code-snippets`: `188a277683964a6ab04a09ce5debfa6ee36126c548f42e3409be2e1a818e5eb8`

Primary sources:

- https://code.visualstudio.com/docs/editing/userdefinedsnippets
- https://github.com/microsoft/node-jsonc-parser

Additive test actually performed:

Microsoft jsonc-parser performed actual JSONC parsing; the VS Code and Sublime application structures were not loaded.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: 3.3.1
