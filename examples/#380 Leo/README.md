# #380 Leo

## Verified on November 18, 2026

The official Leo simulator executed the original greeting body and returned the exact ASCII array. Its current function declaration syntax was applied if required.

Run `leo run main`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Prior attempt](verification/native_20261118_prior_attempt.json).

<details>
<summary>Earlier instructions and evidence</summary>

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Compile Leo and return the 13-byte ASCII of Hello, World! as the result of the main transition.

Leo circuits return typed data instead of printing text: the transition exposes an array of 13 u8. program.json identifies the local program; no deploy or network transaction is required.

## Toolchain and reproduction

Original Leo/Aleo; version to be recorded

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
leo build
```

```text
leo run main
```

## Expected result and status

Output array [72u8,101u8,108u8,108u8,111u8,44u8,32u8,87u8,111u8,114u8,108u8,100u8,33u8].

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compiler/runtime was run for this item.

Blockers: Leo compiler/runtime not set up; local build and evaluation pending.

## Primary sources

- https://github.com/ProvableHQ/leo
- https://provable.com/blog/introducing-the-leo-native-testing-framework

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.leo` | [main.leo](src/main.leo) Syntax and behavior verified |

</details>
