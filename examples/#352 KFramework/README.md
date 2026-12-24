# #352 KFramework

## Verified on November 18, 2026

The official K Framework compiled the original rewriting semantics. Running the original input produced the expected greeting in the k cell.

Run `kompile hello.k --backend llvm --syntax-module HELLO; krun input.hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `KFramework`, type `programming`, language_id `9479532`.

Define a small K behavior that rewrites the hello term into the greeting string value in the k cell.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires K Framework with configured backend and builtin STRING modules.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
kompile hello.k --main-module HELLO --syntax-module HELLO; krun input.hello
```

Expected result: Definition compiled; final k cell contains "Hello, World!".

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The rule is a real K behavior rewrite; missing toolchain kompile/krun. No rules are interpreted with a homemade simulator.

Remaining requirements:

- K Framework kompile/krun and backend are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://kframework.org/docs/user_manual/](https://kframework.org/docs/user_manual/)
- [https://github.com/runtimeverification/k](https://github.com/runtimeverification/k)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.k` | [hello.k](hello.k) Syntax and behavior verified |

</details>
