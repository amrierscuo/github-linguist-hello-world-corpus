# #220 Frege

Canonical entry `Frege`, type `programming`, language_id `116`.

Compile the Frege functional module Hello to JVM bytecode and invoke its main.

## Toolchain and reproduction

Official Frege compiler and runtime JVM jar — 3.25.153; commit 2abfb8f17a795185503b537625afc0cd57e1fac9; Merge: 067cad05 ea4fe246; Author: Ingo Wechsung ; Date:   Sat Jul 11 10:33:45 2026 +0200; ;     Merge pull request #401 from poeik/native-gen-fixes;     ;     Native gen fixes. Test environment: **Windows x64**.

Official 3.25.153 and JDK 21 on Windows. On Linux the classpath separator is : instead of ;. Generated Java and classes remain in build.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
java -jar .tools/frege-3.25.153.jar -d build Hello.fr; java -cp ".tools/frege-3.25.153.jar;build" Hello
```

Expected result: Compiler exit 0; Hello execution exit 0 and exact greeting.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The Frege compiler produced and compiled the real Java; the second command runs those classes with the Frege runtime. No hand-written Java equivalent is run.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://github.com/Frege/frege](https://github.com/Frege/frege)
- [https://github.com/Frege/frege/wiki/Getting-Started](https://github.com/Frege/frege/wiki/Getting-Started)
- [https://repo.maven.apache.org/maven2/org/frege-lang/frege/3.25.153/](https://repo.maven.apache.org/maven2/org/frege-lang/frege/3.25.153/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.fr` | [Hello.fr](Hello.fr) verified |
