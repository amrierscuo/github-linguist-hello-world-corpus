# #050 B (Formal Method)

## Verified on November 18, 2026

The ProB animator invoked the unchanged hello operation and recorded the exact returned greeting.

Run `probcli HelloWorld.mch -init -i; select hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `B (Formal Method)`, type `programming`, `language_id: 993355937`.

Define a Classical B machine with a constant greeting equal to Hello, World! and a hello operation that returns that constant.

## Toolchain and reproduction

probcli, unavailable / not verified. Test environment: **Windows x64**.

Requires ProB/probcli or ProB2 UI with parser Classical B. The actual version must be recorded when the toolchain will be available.

Command/procedure from the example directory:

```text
ProB2 UI: open HelloWorld.mch, execute setup of the constants and the hello operation, check result = "Hello, World!".
```

Expected result: Machine loaded and typed; operation hello enabled and output result exactly Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

This canonical entry is the B formal method. The machine does not print: the greeting is the symbolic value and the result of the operation. No B parser/animator was executed in this test.

Remaining requirements:

- probcli toolchain not installed or not available in this isolated verification environment.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain and SHA-256 of artifacts. `path_normalization` describes the replacements of artifacts.
machine paths; source bytes remain those identified by checksums.
If the log only records the availability of the tools, no parsing or runtime is attested.
Tools, dependencies and verification products remain in the work directory.

## Primary sources

- [https://prob.hhu.de/w/index.php?title=Summary_of_B_Syntax](https://prob.hhu.de/w/index.php?title=Summary_of_B_Syntax)
- [https://prob.hhu.de/w/index.php?title=ProB_Cli](https://prob.hhu.de/w/index.php?title=ProB_Cli)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mch` | [HelloWorld.mch](HelloWorld.mch) Syntax and behavior verified |

</details>
