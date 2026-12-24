# #712 Tea

## Verified on November 18, 2026

The Tea compiler compiled the original template. The runtime accepted the original template parameter and emitted the exact rendered text.

Run `java -cp <TeaTrove classpath> TeaCheck.java`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Rendering a Tea template with the audience = World parameter.

Tea Template in the Java TeaTrove system: the text region and the audience expression produce the greeting.

## Toolchain and reproduction

TeaTrove Tea compiler/runtime, version to be recorded

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
TeaTrove: compile hello.tea and invoke hello with parameter World
```

## Expected result and status

Hello, World! with a final newline.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime was run for this item.

Blockers: TeaTrove compiler/runtime not available; parser and rendering pending.

## Primary sources

- https://github.com/teatrove/teatrove/wiki/Tea-Templates

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tea` | [hello.tea](hello.tea) Syntax and behavior verified |

</details>
