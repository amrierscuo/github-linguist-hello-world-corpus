# #453 Myghty

## Verified on November 18, 2026

The original Myghty template was rendered by its historical engine using an independent audience parameter and emitted the exact greeting.

Run `python2.7 check.py (with Myghty and MyghtyUtils)`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Myghty`, type `programming`, language_id `239`.

Render a Myghty component with a parameter declared in the args block.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

It requires the historical Myghty engine and a compatible Python version, according to its Interpreter API.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
Configure Myghty Interpreter with the folder's component_root and invoke hello.myt with name=World.
```

Expected result: Hello, World!

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original component; historical engine not configured. The name is an args parameter and the expression inserts it into the body.

Remaining requirements:

- Historical Myghty template runtime/Python compatibility is not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://pythonhosted.org/Myghty/documentation.html](https://pythonhosted.org/Myghty/documentation.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.myt` | [hello.myt](hello.myt) Syntax and behavior verified |

</details>
