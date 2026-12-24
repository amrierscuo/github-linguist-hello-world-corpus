# #263 Golo

Canonical entry `Golo`, type `programming`, language_id `133`.

Compile and run a Golo module with main, local binding and concatenation.

## Toolchain and reproduction

Official Eclipse Golo compiler and JVM runtime, 3.4.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Eclipse Golo 3.4.0 portable and JDK 21. The test invokes org.eclipse.golo.cli.Main with the classpath of JARs of the original distribution.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
golo check --files hello.golo; golo golo --files hello.golo
```

Expected result: Both commands exit 0; execution prints the exact greeting.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Check and on-the-fly compilation are performed by the original Eclipse compiler. The file ends with a newline, significant for Golo syntax.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://golo-lang.org/](https://golo-lang.org/)
- [https://golo-lang.github.io/documentation/next/](https://golo-lang.github.io/documentation/next/)
- [https://github.com/eclipse-archived/golo-lang](https://github.com/eclipse-archived/golo-lang)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.golo` | [hello.golo](hello.golo) verified |
