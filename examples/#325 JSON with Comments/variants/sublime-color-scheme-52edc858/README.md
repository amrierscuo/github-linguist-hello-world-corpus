# 0325: JSON with Comments: `.sublime-color-scheme`

Role: Color scheme: name of the greeting, textual colors.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Node.js 22.20.0 + jsonc-parser 3.3.1. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
Open/interpret with VS Code or Sublime Text according to the role; the file is only a fixture and is not installed in the user preferences.
```

Expected result: Configuration recognized; insertion/name of the greeting according to the role. For the theme: color rule, no output of the greeting.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The language parser accepted the file; the application-specific schema, loader and semantics remain unverified.

SHA-256 of variant files:

- `hello.sublime-color-scheme`: `1f4c7a4cd76afe93ee5ad30849450be915c07da90f9b6f17ad331b3b5d2ae2a5`

Primary sources:

- https://www.sublimetext.com/docs/color_schemes.html
- https://github.com/microsoft/node-jsonc-parser

Additional test actually performed:

Microsoft jsonc-parser performed actual JSONC parsing; the VS Code and Sublime application structures were not loaded.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: 3.3.1
