# #203 FPP

## Verified on November 18, 2026

The FPP command-line tool analyzed the original model and its compiler representation exposes the expected greeting constant.

Run `fpp-check hello.fpp; fpp-to-json -d output hello.fpp`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `FPP`, type `programming`, language_id `252360067`.

Declare a Greeting string constant in the Corpus module of the NASA FPP language.

## Toolchain and reproduction

Required authentic toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64**.

Requires the authentic NASA FPP tools. The current upstream build uses Scala/sbt and JDK 25; they are not configured here. The model is an FPP declaration, so the goal is the value of the constant, not a standalone console process.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
fpp-check hello.fpp; fpp-to-xml -d build hello.fpp
```

Expected result: FPP accepted; constant Corpus.Greeting equal to Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Greeting is the actual value of the constant. No generic XML or YAML check replaces fpp-check.

Remaining requirements:

- FPP analysis/translation tools are unavailable; current upstream build requires Scala sbt and JDK 25.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://nasa.github.io/fpp/fpp-spec.html](https://nasa.github.io/fpp/fpp-spec.html)
- [https://nasa.github.io/fpp/fpp-users-guide.html](https://nasa.github.io/fpp/fpp-users-guide.html)
- [https://github.com/nasa/fpp](https://github.com/nasa/fpp)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.fpp` | [hello.fpp](hello.fpp), [consumer.fpp](variants/ext-fppi-2e66707069/consumer.fpp) created; verification pending |
| `.fppi` | [hello.fppi](variants/ext-fppi-2e66707069/hello.fppi) created; verification pending |

</details>
