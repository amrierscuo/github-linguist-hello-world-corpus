# #829 q

## Verification status

Syntax and behavior: **pending**. KX kdb+, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The PeachQ run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

The published PeachQ implementation executed the unchanged q script. Its console printed the exact greeting.

Run `q hello.q (then close STDIN)`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Run a q file that writes the greeting.

## Toolchain

KX q runtime

## Procedure

q hello.q; record output and exit from the test runtime.

## Expected result

Hello, World!

## Status

Syntax and behavior verification pending.

- 1 is the console text handle; the sample uses KX's canonical q language.

Remaining requirements:
- KX q runtime unavailable.

## Primary sources

- [https://code.kx.com/q/ref/file-text/](https://code.kx.com/q/ref/file-text/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.q` | [hello.q](hello.q) created; verification pending (unofficial reference run only) |

</details>
