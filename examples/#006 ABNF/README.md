# #006 ABNF

`hello.abnf` defines the `greeting` rule, which recognizes exactly the 13
ASCII `Hello, World!` characters. It uses ABNF RFC 5234 with the `%s` extension
of RFC 7405 to make matching case-sensitive. The file is ASCII
with CRLF terminators.

## Toolchain and commands

**Python 3.10 or later** and the external package **abnf 2.9.0**. Isolated
installation, from the example folder (Windows PowerShell):

```powershell
python -m venv .venv
.venv/Scripts/python.exe -m pip install abnf==2.9.0
.venv/Scripts/python.exe verify.py
```

`verify.py` loads the file into the library parser; it does not implement an ABNF
parser of its own. It accepts the exact greeting and checks that it rejects three
counterexamples: a changed capital, the missing comma and a final space.
The construction phase of the parser is part of the verification.

Expected result: code 0, confirmation of grammar loading,
`ACCEPT: Hello, World!`, three `REJECT` lines and
`PASS: syntax and exact greeting semantics`.

## Status

syntax **verified** and behavior **verified** with abnf 2.9.0 with
Python 3.13.9 on Windows x64. Actual command, output, exit code and hashes
are in `verification/abnf.json`. The dependency used in the session is isolated
in the working folder external to the corpus.

## Primary sources

- [RFC Editor, RFC 5234: ABNF](https://www.rfc-editor.org/rfc/rfc5234).
- [RFC Editor, RFC 7405: case-sensitive strings](https://www.rfc-editor.org/rfc/rfc7405.html).
- [abnf, project and parser API](https://github.com/declaresub/abnf).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.abnf` | [hello.abnf](hello.abnf) verified |
