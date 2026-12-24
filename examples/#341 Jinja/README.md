# #341 Jinja

Canonical entry `Jinja`, type `markup`, language_id `147`.

Compile a parametric Jinja template and verify the greeting for World, Reader and a missing parameter.

## Toolchain and reproduction

Official Jinja compiler/runtime, jinja2 3.1.6. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Jinja 3.1.6 already present on Python 3.13.9. Environment uses StrictUndefined and keep_trailing_newline=True.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py hello.jinja
```

Expected result: Hello, World! and PASS of the parametric checks.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The real engine compiles the template and renders two exact values. The absence of the parameter must raise UndefinedError. No alternative template engine is used.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://jinja.palletsprojects.com/en/stable/api/](https://jinja.palletsprojects.com/en/stable/api/)
- [https://jinja.palletsprojects.com/en/stable/templates/](https://jinja.palletsprojects.com/en/stable/templates/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.jinja` | [hello.jinja](hello.jinja) verified |
| `.j2` | [hello.j2](variants/j2-d70c3c7d/hello.j2) syntax and behavior verified |
| `.jinja2` | [hello.jinja2](variants/jinja2-dda60d41/hello.jinja2) syntax and behavior verified |

## Additional extension verification

- `.j2`: verified on November 4, 2026. [Evidence](verification/native_20261104_341_variants_result.json).
- `.jinja2`: verified on November 4, 2026. [Evidence](verification/native_20261104_341_variants_result.json).
