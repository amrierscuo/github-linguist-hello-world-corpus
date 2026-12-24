# #137 Cool

## Verified on November 18, 2026

The Stanford Cool compiler translated the unchanged sample and the MIPS simulator executed the original print expression.

Run `coolc -o greeting.s hello.cl; spim -file greeting.s`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Cool`, type `programming`, `language_id: 68`.

Define the Main class of the Cool language, inherit IO and print the greeting through out_string and String.concat.

## Toolchain and reproduction

Required native toolchain unavailable or not configured, unavailable version / not verified. Test environment: **Windows x64**.

Requires Stanford's Cool reference compiler and its compatible SPIM/trap handler runtime. The exact command of the runtime depends on the wrapper provided by the distribution and must be recorded in future verification.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
coolc -o hello hello.cl; run hello with the wrapper/SPIM of the same Cool distribution
```

Expected result: Cool typecheck/codegen successful; MIPS/SPIM runtime emits Hello, World! followed by a newline.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Cool here is Classroom Object-Oriented Language. Main.main returns Object; out_string returns a compatible SELF_TYPE. The strings are concatenated by the String.concat method. No invented lexer/compiler or equivalents in another language were used.

Remaining requirements:

- Stanford Cool coolc and compatible SPIM runtime are unavailable.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://web.stanford.edu/class/cs143/materials/cool-manual.pdf](https://web.stanford.edu/class/cs143/materials/cool-manual.pdf)
- [https://web.stanford.edu/class/cs143/](https://web.stanford.edu/class/cs143/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cl` | [hello.cl](hello.cl) Syntax and behavior verified |

</details>
