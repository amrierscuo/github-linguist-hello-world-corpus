# #616 Rich Text Format

Canonical entry `Rich Text Format`, type `markup`, language_id `51601661`.

Decode an original Rich Text Format document into the greeting in plain text.

## Toolchain and reproduction

Existing striprtf authentic format parser, 0.0.33. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Existing striprtf 0.0.33 parser.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The real parser interprets rtf1, font table, f0 and par: comparison of the decoded body. The goal is text extraction, not graphical layout.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://learn.microsoft.com/en-us/previous-versions/office/developer/office2007/aa338117(v=office.12)](https://learn.microsoft.com/en-us/previous-versions/office/developer/office2007/aa338117(v=office.12))

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rtf` | [hello.rtf](hello.rtf) verified |
