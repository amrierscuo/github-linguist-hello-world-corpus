# #714 Terra

## Verified on November 18, 2026

Terra JIT-compiled the original function and invoked the C standard library puts with the greeting.

Run `terra hello.t`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

JIT-compile a Terra function and print Hello, World!.

The host Lua program declares a Terra function, imports puts and invokes it; Lua without Terra does not run this language.

## Toolchain and reproduction

Terra with LLVM/Clang, version to be recorded

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
terra hello.t
```

## Expected result and status

Hello, World! on stdout.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime was run for this item.

Blockers: Terra runtime not set up; JIT verification and C call pending.

## Primary sources

- https://terralang.org/getting-started.html

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.t` | [hello.t](hello.t) Syntax and behavior verified |

</details>
