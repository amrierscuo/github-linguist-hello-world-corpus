# #738 Untyped Plutus Core

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with uplc 1.73.0.0.

## Official run on December 24, 2026

The Plutus project at IntersectMBO defines this core language, and uplc is its own program for it:

```text
$ uplc evaluate --input hello.uplc
(con string "Hello, World!")
```

A copy without the last parenthesis was refused with exit code 1. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- The program is one constant. No blockchain, wallet or transaction was involved.

## Reference run on November 5, 2026 (unofficial, not counted)

Aiken 1.1.24 has its own parser and evaluator for this language. It gave the same value.

The maintained Aiken native UPLC parser and CEK evaluator loaded the exact original program and evaluated it to (con string "Hello, World!") with recorded positive CPU/memory budget usage. This verifies the pure UPLC constant only; no blockchain, wallet, deployment or transaction was involved.

[Native commands, versions, outputs and SHA-256](verification/native_20261105_target546_main.json).

Command: `aiken uplc eval hello.uplc`.

<details>
<summary>Original instructions and earlier status</summary>

Parse and evaluate an Untyped Plutus Core constant string.

## Toolchain

UPLC parser/CEK evaluator

## Procedure

Use the official UPLC parser/evaluator of the compatible version to evaluate hello.uplc.

## Expected result

Hello, World!

## Status

Syntax and behavior verification pending.

The program is a constant, no transactions or deployment.

Remaining requirements:
- UPLC/CEK toolchain not set up; evaluation pending.

## Primary sources

- [https://plutus.cardano.intersectmbo.org/docs/](https://plutus.cardano.intersectmbo.org/docs/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.uplc` | [hello.uplc](hello.uplc) syntax and behavior verified |

</details>
