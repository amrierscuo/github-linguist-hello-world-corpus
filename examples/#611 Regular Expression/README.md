# #611 Regular Expression

## Latest recorded verification

Latest extension checks:
- `.regex`: CPython re engine: exact named capture, rejection controls. [Evidence](verification/native_20261104_followup_2e7265676578.json).

Canonical entry `Regular Expression`, type `data`, language_id `363378884`.

Compile a Python regex that recognizes the greeting and captures World.

## Toolchain and reproduction

Python standard-library re regular expression engine, 3.13.9. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Python 3.13.9 native re; declared dialect with a named group (?P<name>...).

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Valid fullmatch, and Reader/extra punctuation checks rejected by the real engine.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://docs.python.org/3/library/re.html](https://docs.python.org/3/library/re.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.regexp` | [hello.regexp](hello.regexp) verified |
| `.regex` | [hello.regex](variants/regex-b64e0ba7/hello.regex) syntax and behavior verified |