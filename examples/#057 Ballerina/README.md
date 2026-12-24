# #057 Ballerina

## Verified on November 18, 2026

The official Ballerina CLI compiled the original file on Java 25 and ran it from the console. The program printed the exact greeting.

Run `bal run --offline hello.bal`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Ballerina`, type `programming`, `language_id: 720859680`.

Concatenate and print Hello, World! with io:println in Ballerina.

## Toolchain and reproduction

bal, unavailable / not verified. Test environment: **Windows x64**.

Requires the Ballerina Swan Lake distribution with ballerina/io. Local version unavailable, to be recorded before verification.

Command/procedure from the example directory:

```text
bal version; bal run hello.bal
```

Expected result: Compilation and execution succeeded; stdout Hello, World! followed by a newline.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original source with public main function and local string. It was not compiled or executed since bal is not present.

Remaining requirements:

- bal toolchain not installed or not available in this isolated verification environment.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain and SHA-256 of artifacts. `path_normalization` describes the replacements of artifacts.
machine paths; source bytes remain those identified by checksums.
If the log only records the availability of the tools, no parsing or runtime is attested.
Tools, dependencies and verification products remain in the work directory.

## Primary sources

- [https://ballerina.io/learn/by-example/hello-world/](https://ballerina.io/learn/by-example/hello-world/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bal` | [hello.bal](hello.bal) Syntax and behavior verified |

</details>
