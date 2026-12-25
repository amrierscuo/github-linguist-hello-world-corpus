# #463 Nearley

## Latest recorded verification

Latest extension checks:
- `.nearley`: Nearley original compiler emits a parser from this grammar file; the parser recognizes the exact greeting. [Evidence](verification/native_20261104_followup_2e6e6561726c6579.json).

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Compile a Nearley grammar and recognize Hello, World!.

The nearleyc compiler generates the parser from the original grammar; the driver feeds the greeting to the Nearley parser and compares the single result. hello.js is generated only in the copy in work.

## Toolchain and reproduction

Nearley 2.20.1, Node 22.20.0

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
nearleyc hello.ne -o hello.js
```

```text
node verify.js
```

## Expected result and status

Hello, World! followed by a newline; exit0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Screenshot

![Screenshot of the Nearley sample](verification/screenshot_20261224.png)

Complete railroad diagram of the grammar, drawn by the nearley-railroad tool of nearley 2.20.1. The heading above the diagram was left out. The recorded test ran on Windows.

The image contains only a diagram of this project's grammar. nearley is distributed under the MIT License, and the style of the diagram comes from railroad-diagrams (CC0 1.0). The image is excluded from the project's MIT License. [nearley](https://nearley.js.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/463.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784344), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- https://nearley.js.org/docs/grammar
- https://nearley.js.org/docs/parser

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ne` | [hello.ne](hello.ne) verified |
| `.nearley` | [hello.nearley](variants/nearley-659604fb/hello.nearley) syntax and behavior verified |