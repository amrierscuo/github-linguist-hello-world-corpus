# #204 Factor

## Latest recorded verification

**Syntax and behavior verified** on November 5, 2026.

Authentic Factor VM loaded the unchanged script, concatenated the two stack strings and printed exactly Hello, World!. No listener or UI was started.

[Native commands, versions, outputs and SHA-256](verification/native_20261105_batch_main.json). [Earlier evidence](verification/native.json).

## Extension results

- `.factor`: syntax and behavior verified.

<details>
<summary>Original instructions and earlier status</summary>

Canonical entry `Factor`, type `programming`, language_id `108`.

Concatenate two strings on the Factor stack and print the greeting.

## Toolchain and reproduction

Required authentic toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64**.

It requires the VM of the Factor language and its image/libraries. Use the executable of the factorcode.org distribution, avoiding the GNU command of the same name for integer factorization.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
factor hello.factor
```

Expected result: One line Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

USING imports io and sequences; concatenates strings before print. The VM is absent.

Remaining requirements:

- Factor language VM/image is unavailable; GNU coreutils factor would not verify Factor language.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://factorcode.org/](https://factorcode.org/)
- [https://github.com/factor/factor](https://github.com/factor/factor)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.factor` | [hello.factor](hello.factor) syntax and behavior verified |

</details>
