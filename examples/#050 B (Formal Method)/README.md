# #050 B (Formal Method)

## Verified on November 18, 2026

The ProB animator invoked the unchanged hello operation and recorded the exact returned greeting.

Run `probcli HelloWorld.mch -init -i; select hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

## Screenshot

![Screenshot of the B (Formal Method) sample](verification/screenshot_20261224.png)

State graph of the machine, computed by ProB 1.16.1 and drawn with Graphviz. The greeting is the value of a constant. The operation hello returns it and leaves the state unchanged. ProB drew no arrow for it. In the recorded test ProB also ran this operation.

The image contains only a graph of this project's machine. ProB is distributed under the Eclipse Public License 1.0. The image is excluded from the project's MIT License. [ProB](https://prob.hhu.de/), [Graphviz](https://graphviz.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/050.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784020), [record with versions and SHA-256](verification/screenshot_20261224.json).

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
