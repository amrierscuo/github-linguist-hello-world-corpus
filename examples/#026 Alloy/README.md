# #026 Alloy

Canonical entry `Alloy`, type `programming`, `language_id: 13`.
`hello.als` binds a single `Greeting` to have the `Hello, World!` text,
requires an instance with `run showGreeting` and checks the statement on the text
with `check GreetingIsHelloWorld`, both within scope 3.

## Toolchain and reproduction

verified on Windows x64 with **Alloy 6.2.0**, including the **SAT4J** solver, and
**Microsoft OpenJDK 21.0.12.1**. You need a JDK to launch the Java source.
Download the official JAR from Maven Central into the local `.tools` directory, then:

```powershell
java -version
java -jar .tools/alloy-6.2.0.jar version
java -jar .tools/alloy-6.2.0.jar commands hello.als
java -Dorg.slf4j.simpleLogger.defaultLogLevel=error --class-path .tools/alloy-6.2.0.jar AlloyCheck.java hello.als
```

Maven artifact: `org.alloytools:org.alloytools.alloy.dist:6.2.0`.
The JAR is called `org.alloytools.alloy.dist-6.2.0.jar` at the source; rename it
locally `alloy-6.2.0.jar` for the commands above. SHA-256 verified in the log:
`6037cbeee0e8423c1c468447ed10f5fcf2f2743a2ffc39cb1c81f2905c0fdb9d`.

`AlloyCheck.java` is an original harness: it delegates parsing, typecheck, translation
and solving to the official Alloy API. Expected result: `showGreeting: SAT` with
a single string atom `"Hello, World!"`, `GreetingIsHelloWorld: UNSAT counterexample`,
scope 3, and `PASS` for all assertions. It includes a negative control with a
malformed signature rejected by the real parser.

## Status and evidence

Artifact created; syntax **verified**; behavior **verified** with SAT4J.
The absence of counterexamples is attested within the specified broom, not beyond the
search limits. Field assessment controls the instance string
the previous `exec` CLI had finished without producing a return;
the only 0 code of that command was not used as behavior test.
No residual requirement for verification within broom 3.

Log: [alloy.json](verification/alloy.json), with commands, API output,
version and SHA-256 of artifacts. `path_normalization` documents the normalized
paths; the sources and results of the solver remain unchanged.

## Screenshot

![Screenshot of the Alloy sample](verification/screenshot_20261224.png)

Complete window of the Alloy Analyzer 6.2.0 visualizer. It shows the instance that the analyzer found for the sample. A small host program solved the first command of the sample and opened this window, with its text size set to 24. The recorded test ran the same version on Windows, without a window.

Alloy Analyzer, © 2006-2009 Felix Chang and later contributors, MIT License. The full notice is kept with the image. The image is excluded from the project's MIT License. [Alloy notice](../../site/screenshots/Alloy-MIT.txt), [Alloy](https://alloytools.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/026.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507470), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Official sources

- [Alloy documentation and API](https://alloytools.org/documentation.html).
- [Distribution and requirements](https://github.com/AlloyTools/org.alloytools.alloy).
- [Official Maven Central 6.2.0 JAR](https://repo.maven.apache.org/maven2/org/alloytools/org.alloytools.alloy.dist/6.2.0/).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.als` | [hello.als](hello.als) verified |
