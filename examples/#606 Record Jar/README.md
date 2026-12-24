# #606 Record Jar

Canonical entry `Record Jar`, type `data`, language_id `865765202`.

Read an original Record Jar in the format of the language subtags registry.

## Toolchain and reproduction

Existing language_data authentic format parser, 1.4.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

language-data 1.4.0 and its existing registry_parser.parse_file.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

An original private-use qaa fixture contains Description Hello, World!. It is not presented as an authoritative IANA copy. The real parser decodes header, separator and record, compared by the helper.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.rfc-editor.org/rfc/rfc5646#section-3.1.1](https://www.rfc-editor.org/rfc/rfc5646#section-3.1.1)
