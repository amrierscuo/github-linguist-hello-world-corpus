# #829 q

## Verification status

Rank **D** ([what the ranks mean](../../docs/RANKS.md)). PeachQ, an independent implementation, ran it; kdb+ did not. Original program still to run: KX kdb+.

## Reference run on November 18, 2026 (by an independent program)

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

The rank at the top of this page says what was checked.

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
