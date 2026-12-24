# #817 hoon

## Verified on November 18, 2026

Vere’s actual offline evaluator ran the original Hoon expression and produced the declared greeting.

Run `urbit eval < hello.hoon`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Evaluate a Hoon string in the gate of a say generator.

## Toolchain

Urbit Hoon compiler/dojo

## Procedure

Insert hello.hoon into the test pier as gen/hello.hoon and invoke +hello in the dojo.

## Expected result

Hello, World!

## Status

Syntax and behavior verification pending.

Original say generator structure: the outer gate produces %say and the inner gate returns a %noun cord.

Remaining requirements:
- Urbit pier/Hoon compiler unavailable; type check of the generator and result pending.

## Primary sources

- [https://docs.urbit.org/hoon/](https://docs.urbit.org/hoon/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.hoon` | [hello.hoon](hello.hoon) Syntax and behavior verified |

</details>
