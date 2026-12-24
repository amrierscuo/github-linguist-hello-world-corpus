# #132 ColdFusion CFC

## Verified on December 18, 2026 with Adobe ColdFusion 2025

Adobe ColdFusion 2025.0.15 (developer profile, started with CommandBox 6.3.5) served the unchanged `check.cfm`, which created the unchanged `Greeting.cfc`, checked hello() = Hello, World! and hello("Reader") = Hello, Reader!, and returned Hello, World! with HTTP 200. [Evidence](verification/native_20261218_adobe_coldfusion.json).

## Earlier run on November 18, 2026 (Lucee Express 6.2.9.4, unofficial, superseded)

The Lucee Express runtime (an independent CFML engine, not Adobe ColdFusion) loaded the unchanged CFC from its original harness and both original assertions passed. The real HTTP response contained the exact greeting.

Run the Lucee Express server on a private loopback port, then fetch `/check.cfm`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `ColdFusion CFC`, type `programming`, `language_id: 65`.

Define the CFML Greeting component and call hello() from the check template, also checking a different recipient.

## Toolchain and reproduction

Required native toolchain unavailable or not configured, unavailable version / not verified. Test environment: **Windows x64**.

Requires a CFML engine with script component/function syntax. The CFC file defines a public method with a string and default argument; check.cfm uses new Greeting and throws an exception for unexpected results.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
Local Lucee/Adobe ColdFusion server: serve check.cfm with Greeting.cfc in the same directory; curl http://localhost:<port>/check.cfm
```

Expected result: Component loaded; hello() returns Hello, World!; hello("Reader") returns Hello, Reader!; HTTP response with the greeting.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

The canonical CFC entry is separate from the ColdFusion template. The greeting is the actual result of a method, and the check uses a second argument. No invocation of the component is verified as long as the engine is missing.

Remaining requirements:

- No Adobe ColdFusion/Lucee engine is configured to load and invoke the component.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://docs.lucee.org/reference/tags/component.html](https://docs.lucee.org/reference/tags/component.html)
- [https://docs.lucee.org/reference/tags/function.html](https://docs.lucee.org/reference/tags/function.html)
- [https://docs.lucee.org/guides/cookbooks/component.html](https://docs.lucee.org/guides/cookbooks/component.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cfc` | [Greeting.cfc](Greeting.cfc) Syntax and behavior verified |

</details>
