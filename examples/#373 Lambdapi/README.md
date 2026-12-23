# #373 Lambdapi

## Verified on November 19, 2026

The actual proof assistant type-checked and normalized the original greeting. Its resulting list of thirteen natural numbers decodes to the exact ASCII string.

Run `lambdapi check hello.lp (in the recorded minimal package)`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Define in Lambdapi a list of13natural numbers coding ASCII Hello, World!.

Nat, zero, succ and List are declared in the file, without implied libraries. n32 etc. define unary numbers; greeting concatenates the cons/nil. type and compute values require the original processing engine.

## Toolchain and reproduction

Original Lambdapi; version to be recorded

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
lambdapi check hello.lp
```

```text
lambdapi check hello.lp
```

## Expected result and status

greeting is well typed; compute normalizes the 13naturals72,101,108,108,111,44,32,87,111,114,108,100,33.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compilatore/runtime performed for this item.

Blockers: Lambdapi/OCaml environment not set up; type check and normalization pending.

## Primary sources

- https://lambdapi.readthedocs.io/en/stable/commands.html
- https://lambdapi.readthedocs.io/en/stable/queries.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lp` | [hello.lp](hello.lp) Syntax and behavior verified |

</details>
