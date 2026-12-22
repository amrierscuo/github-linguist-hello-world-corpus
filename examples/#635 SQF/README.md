# #635 SQF

## Verification status

Syntax and behavior: **verified** on December 22, 2026 with PoseidonEvaluator from Bohemia Interactive's Arma: Cold War Assault source.

## Official run on December 22, 2026

Bohemia Interactive publishes the engine of Arma: Cold War Assault as [source code](https://github.com/BohemiaInteractive/CWR). Its small evaluator program was built from that source on a GitHub-hosted runner and ran the unchanged file:

```text
PoseidonEvaluator hello.sqf
[LOG] Hello, World!
```

A copy with other text printed that text. Two copies with unbalanced round brackets were rejected.

Limits:

- This is the script engine of Arma: Cold War Assault, not Arma 3, and no game was started. In this command-line program, diag_log writes to standard output with a [LOG] prefix instead of the game's log file.
- A copy without the closing square bracket printed nothing, but the program reported no error and exited with 0.

[Commands, output and SHA-256](verification/native_20261222_poseidon.json).

![Saved output of the SQF run](verification/native_20261222_poseidon.png)

## Reference run on November 18, 2026 (unofficial, not counted)

The standalone SQF-VM interpreted the original format/diag_log program and recorded the greeting in its diagnostic output.

Run `sqfvm -a --input-sqf hello.sqf`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Run SQF and write Hello, World! in the log.

The local variable is formatted and written with diag_log; a generic parser C does not replace SQF.

## Toolchain and reproduction

VM SQF Arma, versione da registrare

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
Arma: [] execVM "hello.sqf"
```

## Expected result and status

Hello, World! in the SQF log.

Earlier state, superseded by the status at the top. Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime performed for this item.

Impedimenti: Runtime SQF/Arma unavailable; verification pending.

## Primary sources

- https://community.bohemia.net/wiki/diag_log

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.sqf` | [hello.sqf](hello.sqf), [main.sqf](variants/hqf-981d9d8f/main.sqf) created; `hello.sqf` syntax and behavior verified, `main.sqf` not checked |
| `.hqf` | [hello.hqf](variants/hqf-981d9d8f/hello.hqf) created; verification pending |

</details>
