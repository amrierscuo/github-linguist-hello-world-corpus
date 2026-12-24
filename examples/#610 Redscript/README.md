# #610 Redscript

## Verified on November 19, 2026

The actual compiler created a bundle from the original stand-alone function. The native decompiler read its compiled return instruction and recovered the exact greeting. Scope is the deterministic return value in emitted code.

Run `redscript-cli compile -s scripts -b greeting.redscripts && redscript-cli decompile -b greeting.redscripts -o result`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Redscript`, type `programming`, language_id `686691365`.

Define an original Redscript function that returns the greeting string.

## Toolchain and reproduction

Required genuine redscript compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires the jac3km4/redscript compiler and the runtime/libraries of a compatible game.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
redscript compile with the hello.reds sources and the bundle/script resources cache of your own Cyberpunk 2077; invoke CorpusGreeting.hello() in the corresponding host.
```

Expected result: Hello, World! in the output or in the conforming data, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Source function in the original module; compiler/game runtime not available. Do not infer parsing from syntax similar to other languages.

Remaining requirements:

- Required redscript compiler/runtime and matching host resources are not available/configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://wiki.redmodding.org/redscript](https://wiki.redmodding.org/redscript)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.reds` | [hello.reds](hello.reds) Syntax and behavior verified |

</details>
