# #212 Flix

Canonical entry `Flix`, type `programming`, language_id `800935960`.

Check types/effects of the Flix program and print a concatenation in main with the IO effect.

## Toolchain and reproduction

Official Flix compiler and JVM code generator, The Flix Programming Language 0.77.0. Test environment: **Windows x64**.

Official Flix 0.77.0 and JDK 21. The initialization creates the work project; maintain one main definition. check/run commands operate on the project and do not accept the same file arguments.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
In a working copy: java -jar flix.jar init; replace src/Main.flix with Main.flix; java -jar flix.jar check --no-install --threads 2; java -jar flix.jar run --no-install --threads 2
```

Expected result: Check exit 0; run exit 0; stdout Hello, World! followed by a newline.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The log attests successful check and run on the project containing an identical copy of the source. Dependency resolution of the initialized project produces diagnostics on stderr, without preventing execution.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://doc.flix.dev/getting-started.html](https://doc.flix.dev/getting-started.html)
- [https://doc.flix.dev/build-and-packages.html](https://doc.flix.dev/build-and-packages.html)
- [https://flix.dev/](https://flix.dev/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.flix` | [Main.flix](Main.flix) verified |
