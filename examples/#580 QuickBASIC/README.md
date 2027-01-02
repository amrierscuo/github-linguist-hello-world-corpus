# #580 QuickBASIC

## Verification status

Rank **C** ([what the ranks mean](../../docs/RANKS.md)). FreeBASIC in its QuickBASIC mode ran it; Microsoft QuickBASIC did not. Original program still to run: Microsoft QuickBASIC.

## Reference run on November 18, 2026 (by an independent program)

FreeBASIC compiled the original in QuickBASIC compatibility mode. The resulting native executable printed the exact greeting.

Run `fbc -lang qb hello.bas -x hello; ./hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile and run QuickBASIC console.

## Toolchain

Microsoft QuickBASIC 4.5; DOS emulator

## Procedure

In the DOS runtime: BC HELLO.BAS; LINK HELLO.OBJ; HELLO.EXE (record actual options/versions).

## Expected result

Hello, World!

## Status

The rank at the top of this page says what was checked.

Original source in the PRINT/END subset; a test with another BASIC is not counted as QuickBASIC verification.

Remaining requirements:
- Microsoft QuickBASIC compiler and DOS runtime not available.

## Primary sources

- [https://archive.org/details/ms-quickbasic-4.5](https://archive.org/details/ms-quickbasic-4.5)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bas` | [hello.bas](hello.bas), [main.bas](variants/bi-5b4ad4e3/main.bas) created; verification pending |
| `.bi` | [hello.bi](variants/bi-5b4ad4e3/hello.bi) created; verification pending |

</details>
