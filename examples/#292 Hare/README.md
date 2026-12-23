# #292 Hare

## Verified on November 18, 2026

The official Hare compiler and standard library built the original console program, which printed the greeting.

Run `hare run hello.ha`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Fill Hare and issue Hello, World! using fmt:printfln.

main is exported, audience is a constant string and Hello format, {}! replaces World. The operator! asserts the success of IO. The necessary toolchain includes the native components of Hare.

## Toolchain and reproduction

Hare, harec, QBE backend and assembler/linker; actual versions to be recorded

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
hare build -o hello hello.ha
```

```text
./hello
```

## Expected result and status

stdout Hello, World! followed by newline.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no native parser/compilatore/runtime performed for this item.

Blockers: Hare/harec and QBE not set up; compiler and runtime pending.

## Primary sources

- https://harelang.org/tutorials/introduction/
- https://docs.harelang.org/fmt/

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ha` | [hello.ha](hello.ha) Syntax and behavior verified |

</details>
