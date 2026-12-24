# #445 Moocode

## Verified on November 18, 2026

The native LambdaMOO evaluator executed the exact original statement in a fixture database. Its synthetic player tell verb received the greeting, which the engine recorded in its server log.

Run `moo -e Minimal.db test.db <commands.txt`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Moocode`, type `programming`, language_id `237`.

Send the greeting to the player through a Moocode verb body.

## Toolchain and reproduction

Required genuine toolchain not available/configured, unavailable / not verified. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

It requires a LambdaMOO server and database with player:tell, as well as an authorized test player.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
In a local LambdaMOO server with the LambdaCore database: create a greeting verb on the player, load hello.moo with @program, then invoke player:greeting().
```

Expected result: Hello, World!

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Original verb body; server/database missing, compilation and execution pending.

Remaining requirements:

- LambdaMOO-compatible server/database with a test verb and player is not available.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.moo.mud.org/](https://www.moo.mud.org/)
- [https://github.com/wrog/lambdamoo](https://github.com/wrog/lambdamoo)
- [https://www.wrog.net/moo/pm1.8.1/ProgrammersManual.pdf](https://www.wrog.net/moo/pm1.8.1/ProgrammersManual.pdf)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.moo` | [hello.moo](hello.moo) Syntax and behavior verified |

</details>
