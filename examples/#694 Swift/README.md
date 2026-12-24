# #694 Swift

## Verified on November 18, 2026

The official Swift compiler and runtime evaluated the unchanged script and emitted the exact greeting.

Run `swift hello.swift`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Swift`, type `programming`, language_id `362`.

Run a Swift source with string interpolation and print.

## Toolchain and reproduction

Required genuine swift compiler/runtime, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Requires original Swift toolchain compatible with the system.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
swift hello.swift
```

Expected result: Hello, World! in the conforming result, according to the described scope.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original source; compiler/runtime unavailable.

Remaining requirements:

- Required swift toolchain and matching execution/format resources are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://docs.swift.org/swift-book/documentation/the-swift-programming-language/guidedtour/](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/guidedtour/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.swift` | [hello.swift](hello.swift) Syntax and behavior verified |

</details>
