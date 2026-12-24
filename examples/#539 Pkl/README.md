# #539 Pkl

Canonical entry `Pkl`, type `programming`, language_id `288822799`.

Evaluate a Pkl configuration with string interpolation and serialize it to JSON.

## Toolchain and reproduction

Official Pkl Java evaluator, Pkl 0.32.1 (Windows 10.0, Java 21.0.12.1 ). Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Pkl Java CLI 0.32.1, checksum corresponding to the jpkl asset of the Apple release.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
java -jar /path/to/pkl-0.32.1.jar eval --format json hello.pkl
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The real evaluator reads Pkl and produces name/message with exact values. The Pickle format of the 0534 entry is distinct even though the extension is the same.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://pkl-lang.org/main/current/pkl-cli/index.html](https://pkl-lang.org/main/current/pkl-cli/index.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pkl` | [hello.pkl](hello.pkl) verified |
