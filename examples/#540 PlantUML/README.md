# #540 PlantUML

Canonical entry `PlantUML`, type `data`, language_id `833504686`.

Render a PlantUML sequence diagram with the greeting on the message.

## Toolchain and reproduction

Official PlantUML MIT Light sequence-diagram parser/renderer — PlantUML version 1.2026.8 / 149874a [2026-09-05 15:59:17 UTC]. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official PlantUML 1.2026.8 MIT Light and Java 21; sequence diagrams do not require Graphviz for rendering.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
java -jar /path/to/plantuml-1.2026.8.jar -tsvg hello.puml
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The real renderer produces SVG and the verification reads the text node of the arrow, with exact Hello, World!. The compiled SVG remains in work.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://plantuml.com/sequence-diagram](https://plantuml.com/sequence-diagram)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.puml` | [hello.puml](hello.puml), [driver.puml](variants/iuml-91e3fc09/driver.puml) created; verification pending |
| `.iuml` | [hello.iuml](variants/iuml-91e3fc09/hello.iuml) created; verification pending |
| `.plantuml` | [hello.plantuml](variants/plantuml-b52e863a/hello.plantuml) created; verification pending |
