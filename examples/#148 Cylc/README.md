# #148 Cylc

## Verified on November 18, 2026

Cylc ran the original one-task workflow in foreground. The actual greeting job stdout contained the exact message.

Run `cylc validate workflow; cylc install workflow --workflow-name corpus-greeting; cylc play --no-detach corpus-greeting`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

The canonical entry and order come from the corpus's `reference/languages.yml`. Sources and fixtures are original; any dumps or bundles come from the stated tools.

## Goal

Define a one-cycle Cylc workflow with a task that prints Hello, World!.

flow.cylc uses integer cycling mode and an R1 graph, with an explicit task runtime. The test covers the original configuration and graph validator. To verify the scheduling behavior, you need to run install/play and check the job log; a simple manual execution of the shell script does not count.

## Toolchain and reproduction

Cylc Flow 8.6.6; Python 3.12.3 on Ubuntu WSL

Commands in the example folder with the toolchain available in PATH. Use a temporary copy: databases, objects, audio and other test outputs do not belong in the corpus.

```text
cylc validate .
cylc install . --workflow-name corpus-greeting
```

```text
cylc play corpus-greeting
```

## Expected result and status

Workflow valid; the greeting/1 job produces Hello, World! and the workflow completes its only cycle.

Artifact created: yes. syntax verified: no. behavior verified: no.

The `verification/toolchain.json` log records versions and provenance, SHA-256 of the source, actual commands, exit, stdout and stderr normalized.

Blockers: Cylc 8.6.6 starts the CLI correctly, but validate does not finish within 90 seconds in WSL. The attempt is recorded and the related process was stopped; scheduler and task were not started.

## Primary sources

- https://cylc.github.io/cylc-doc/latest/html/tutorial/runtime/introduction.html
- https://github.com/cylc/cylc-flow

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cylc` | [flow.cylc](flow.cylc) Syntax and behavior verified |

</details>
