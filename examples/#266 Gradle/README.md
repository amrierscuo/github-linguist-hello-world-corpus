# #266 Gradle

Canonical entry `Gradle`, type `data`, language_id `136`.

Register a Gradle task in the Groovy DSL and print the greeting from it during doLast.

## Toolchain and reproduction

Official Gradle distribution Groovy DSL, 8.14.3; JDK 21. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official Gradle 8.14.3 distribution with JDK 21. The project uses no external plugins or repositories. Run in a copy with an isolated GRADLE_USER_HOME.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
gradle --no-daemon --offline --console=plain --max-workers=1 -q hello
```

Exit 0; Hello, World! followed by newline.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The official launcher configures settings.gradle and build.gradle, registers hello and runs its action. The test ends with 0 and exact stdout.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://docs.gradle.org/8.14.3/userguide/tutorial_using_tasks.html](https://docs.gradle.org/8.14.3/userguide/tutorial_using_tasks.html)
- [https://docs.gradle.org/8.14.3/userguide/writing_build_scripts.html](https://docs.gradle.org/8.14.3/userguide/writing_build_scripts.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.gradle` | [build.gradle](build.gradle), [settings.gradle](settings.gradle) verified |
