# #272 Groovy

Canonical entry `Groovy`, type `programming`, language_id `142`.

Interpolate a variable in a Groovy GString and print it.

## Toolchain and reproduction

Official Apache Groovy compiler/runtime jar — Groovy Version: 3.0.24 JVM: 21.0.12.1 Vendor: Microsoft OS: Windows 11. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Apache Groovy 3.0.24, original JAR present in the Gradle 8.14.3 distribution; JDK 21. The test invokes java -cp groovy-3.0.24.jar groovy.ui.GroovyMain hello.groovy.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
groovy hello.groovy
```

Exit 0; exact greeting followed by newline.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The authentic Groovy compiler/runtime parses and runs the source. A Gradle project is not needed for this entry.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://groovy-lang.org/syntax.html#_string_interpolation](https://groovy-lang.org/syntax.html#_string_interpolation)
- [https://groovy-lang.org/](https://groovy-lang.org/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.groovy` | [hello.groovy](hello.groovy), [render.groovy](variants/ext-grt-2e677274/render.groovy), [render.groovy](variants/ext-gtpl-2e6774706c/render.groovy) syntax and behavior verified |
| `.grt` | [hello.grt](variants/ext-grt-2e677274/hello.grt) syntax and behavior verified |
| `.gtpl` | [hello.gtpl](variants/ext-gtpl-2e6774706c/hello.gtpl) syntax and behavior verified |
| `.gvy` | [hello.gvy](variants/ext-gvy-2e677679/hello.gvy) syntax and behavior verified |

## Additional extension verification

- `.groovy`: verified on November 4, 2026. [Evidence](verification/native_20261104_272_variants_result.json).
- `.grt`: verified on November 4, 2026. [Evidence](verification/native_20261104_272_variants_result.json).
- `.gtpl`: verified on November 4, 2026. [Evidence](verification/native_20261104_272_variants_result.json).
- `.gvy`: verified on November 4, 2026. [Evidence](verification/native_20261104_272_variants_result.json).
