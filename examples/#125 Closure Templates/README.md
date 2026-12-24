# #125 Closure Templates

Canonical entry `Closure Templates`, type `markup`, `language_id: 357046146`.

Compile the parametric Soy template and render Hello, World! in text mode; also verify Hello, Reader! by changing the parameter.

## Toolchain and reproduction

Official Google Closure Templates SoyFileSet compiler and SoyTofu renderer, 2024-02-26. Test environment: **Windows x64**.

Download the official Maven JAR com.google.template:soy:2024-02-26 with classifier SoyToJsSrcCompiler into .tools. It also contains SoyFileSet/SoyTofu and the Java dependencies. Requires a JDK; OpenJDK 21.0.12.1 was used here.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
java --class-path .tools/soy-2024-02-26-SoyToJsSrcCompiler.jar SoyCheck.java hello.soy
```

Exit 0; Hello, World! and PASS: official Soy compile/render and parameter control.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

SoyCheck.java delegates parsing, typecheck and rendering to the official Soy APIs. Two deprecation warnings for the legacy APIs SoyFileSet.builder /compileTofu do not prevent the positive verification.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://github.com/google/closure-templates](https://github.com/google/closure-templates)
- [https://github.com/google/closure-templates/blob/master/documentation/reference/templates.md](https://github.com/google/closure-templates/blob/master/documentation/reference/templates.md)
- [https://repo.maven.apache.org/maven2/com/google/template/soy/2024-02-26/](https://repo.maven.apache.org/maven2/com/google/template/soy/2024-02-26/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.soy` | [hello.soy](hello.soy) verified |
