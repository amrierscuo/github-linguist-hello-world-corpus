# #528 Parrot Internal Representation

## Verified on November 18, 2026

The native Parrot VM loaded the original source in its declared input mode and executed the greeting instructions.

Run `parrot hello.pir`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Parrot Internal Representation`, type `programming`, language_id `280`.

Run a PIR main with local binding and concatenation via print/say.

## Toolchain and reproduction

Required genuine compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

It requires Parrot VM with the PIR frontend.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
parrot hello.pir
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The :main subroutine is original; interpreter unavailable. PIR uses its own declarations and abstractions compared with PASM.

Remaining requirements:

- Required parrot compiler/interpreter and matching host libraries are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://parrot.github.io/html/docs/user/pir/intro.pod.html](https://parrot.github.io/html/docs/user/pir/intro.pod.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pir` | [hello.pir](hello.pir) Syntax and behavior verified |

</details>
