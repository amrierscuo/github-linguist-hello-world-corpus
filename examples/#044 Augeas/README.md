# #044 Augeas

Canonical entry `Augeas`, type `programming`, `language_id: 25`.

Map Hello, World! followed by a newline into the Augeas greeting node, then verify the get/put round trip.

## Toolchain and reproduction

augparse / libaugeas Ubuntu package extracted locally, augparse 1.14.1 < http://augeas.net/ >. Test environment: **Ubuntu 24.04 WSL2/Linux x86_64**.

Requires Augeas augparse and standard modules of the same version. The test uses Ubuntu 1.14.1 packages extracted into the local work directory and LD_LIBRARY_PATH, without system installation.

Command/procedure from the example directory:

```text
augparse -I . hello.aug
```

Exit 0; test get produces { Hello, World! }; put test reconstructs Hello, World! followed by newline.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The source contains an original lens and two native tests. augparse checks types and tests; the greeting regex does not replace the parser of the language, it is part of the lens itself.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain and SHA-256 of artifacts. `path_normalization` describes the replacements of artifacts.
machine paths; source bytes remain those identified by checksums.
If the log only records the availability of the tools, no parsing or runtime is attested.
Tools, dependencies and verification products remain in the work directory.

## Primary sources

- [https://augeas.net/docs/lenses.html](https://augeas.net/docs/lenses.html)
- [https://augeas.net/docs/language.html](https://augeas.net/docs/language.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.aug` | [hello.aug](hello.aug) verified |
