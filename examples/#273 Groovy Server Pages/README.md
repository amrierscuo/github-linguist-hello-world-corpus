# #273 Groovy Server Pages

## Verified on November 18, 2026

The maintained Apache Grails GSP engine rendered the unchanged original template with its model binding. The emitted page contains the exact greeting.

Run `java -cp <Grails GSP jars> groovy.ui.GroovyMain check.groovy`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Groovy Server Pages`, type `programming`, language_id `143`.

Render a GSP text/plain page by interpolating the name model variable.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Place hello.gsp in grails-app/views and provide the model from the controller.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
Local Grails application: render(view: "/hello", model: [name: "World"]); request the local route and compare the body
```

Expected result: text/plain response Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The ${name} page and expression are real GSP. A generic Groovy renderer would not demonstrate the handling of the directive or the Grails engine; neither is used as proof.

Remaining requirements:

- Native Grails GSP engine and web application context are not configured.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://grails.apache.org/docs-legacy-gsp/6.0.0-M1/guide/](https://grails.apache.org/docs-legacy-gsp/6.0.0-M1/guide/)
- [https://grails.apache.org/guides/creating-your-first-grails-app/4/guide/index.html](https://grails.apache.org/guides/creating-your-first-grails-app/4/guide/index.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.gsp` | [hello.gsp](hello.gsp) Syntax and behavior verified |

</details>
