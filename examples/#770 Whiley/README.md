# #770 Whiley

## Verified on November 18, 2026

The official compiler generated WYIL from the unmodified original. Its interpreter evaluated the greeting function and returned the exact thirteen-byte greeting.

Run `java -cp <Whiley Compiler jars> Check.java`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Whiley`, type `programming`, language_id `888779559`.

Original pure Whiley function greeting() that returns the greeting as an array of integer code points, consistent with the string model of the Whiley specification.

## Toolchain and reproduction

Whiley Compiler / verification backend, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

The official guide documents wy init and wy build. No compiler has been installed for this item.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
In a temporary Whiley project: wy init; copy hello.whiley into src/hello.whiley; wy build; evaluate hello.greeting() with the Whiley runtime.
```

Expected result: Array of 13 code points corresponding to Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Source created from the specification: reading the file is not counted as a syntactic verification.

Remaining requirements:

- Whiley compiler and backend verification absent; pure function defined but not compiled.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://whiley.org/pdfs/WhileyLanguageSpec.pdf](https://whiley.org/pdfs/WhileyLanguageSpec.pdf)
- [https://whiley.org/learn/](https://whiley.org/learn/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.whiley` | [hello.whiley](hello.whiley) Syntax and behavior verified |

</details>
