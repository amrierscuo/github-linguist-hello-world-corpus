# #545 Pony

## Verified on November 18, 2026

The official Pony compiler built the original actor and its native executable sent the exact greeting.

Run `ponyc package; ./package`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Compile Pony and print Hello, World!.

The Main actor receives Env, creates audience and writes with env.out.print.

## Toolchain and reproduction

Original ponyc; version to be recorded

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
ponyc .
```

```text
./main
```

## Expected result and status

Hello, World! followed by a newline; exit0.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime was run for this item.

Blockers: Pony compiler/runtime not set up.

## Primary sources

- https://tutorial.ponylang.io/getting-started/hello-world.html
- https://tutorial.ponylang.io/expressions/variables.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pony` | [main.pony](main.pony) Syntax and behavior verified |

</details>
