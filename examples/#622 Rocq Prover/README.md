# #622 Rocq Prover

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Define the greeting and verify an equality proof, then evaluate it with Compute.

Native processing and the Coq kernel check greeting_value; Compute evaluates the concatenation. Coq8.18 is the version actually executed, not a Rocq9 runtime.

## Toolchain and reproduction

Original Coq8.18.0 (the language now called Rocq Prover)

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
coqc hello.v
```

## Expected result and status

Compute produces "Hello, World!": the string and the test compile.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Screenshot

![Screenshot of the Rocq Prover sample](verification/screenshot_20261224.png)

Complete window of CoqIDE 8.18.0 with its toolbar hidden and its text size set to 12. Coq is now called Rocq Prover. The value of the greeting is in the Messages panel. The recorded test ran the same version without a window.

CoqIDE, © INRIA, CNRS and contributors, GNU LGPL 2.1. The image is under the same license. Tab icon and widget theme: GTK and Adwaita by the GNOME Project (www.gnome.org), GNU LGPL 3.0 or CC BY-SA 3.0. The image is excluded from the project's MIT License. [GNU LGPL 2.1](../../site/screenshots/licenses/LGPL-2.1.txt), [Source of Coq 8.18.0](https://github.com/rocq-prover/rocq/tree/V8.18.0), [GNOME Project](https://www.gnome.org/), [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/622.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507777), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- https://rocq-prover.org/doc/V8.19.2/refman/language/core/definitions.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.v` | [hello.v](hello.v) verified |
| `.coq` | [hello.coq](variants/coq-98f35b68/hello.coq) created; verification pending |
