# #523 Pact

## Verified on November 18, 2026

The official local Pact REPL evaluated the original let/format expression and returned the greeting.

Run `pact < a REPL input containing (load "hello.pact")`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

[Prior attempt](verification/native_20261118_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Pact`, type `programming`, language_id `756774415`.

Evaluate a binding and format of the Kadena Pact language in the local REPL.

## Toolchain and reproduction

Required genuine compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

It requires the Pact interpreter of kadena-io/pact, with the REPL print function.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
pact; (load "hello.pact")
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original Pact source; toolchain absent. This entry refers to the Kadena smart contract language. No deployments or accounts needed.

Remaining requirements:

- Required pact compiler/interpreter and matching host libraries are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://pact-language.readthedocs.io/en/latest/pact-functions.html](https://pact-language.readthedocs.io/en/latest/pact-functions.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pact` | [hello.pact](hello.pact) Syntax and behavior verified |

</details>
