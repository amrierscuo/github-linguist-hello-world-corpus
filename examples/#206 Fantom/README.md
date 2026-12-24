# #206 Fantom

Canonical entry `Fantom`, type `programming`, language_id `110`.

Compile the Fantom Hello script and concatenate the greeting in the main method.

## Toolchain and reproduction

Official Fantom JVM distribution, 1.0.83. Test environment: **Windows x64**.

Portable Fantom 1.0.83 distribution with JVM. The test directly uses java -Dfan.home =<fantom> -cp <fantom>/ lib/java/sys.jar fanx.tools.Fan hello.fan. The log retains the actual command and the JAR hash.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
fan hello.fan
```

Exit 0; stdout exactly Hello, World! followed by newline.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The Fantom -version command returns code 3 in the distribution used, while still reporting the full version; execution exits 0 and produces the exact greeting.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://fantom.org/](https://fantom.org/)
- [https://github.com/fantom-lang/fantom/releases/tag/v1.0.83](https://github.com/fantom-lang/fantom/releases/tag/v1.0.83)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.fan` | [hello.fan](hello.fan) verified |
