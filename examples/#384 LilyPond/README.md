# #384 LilyPond

## Verified on November 18, 2026

The original score was typeset by upstream LilyPond. The SVG contains the exact title and the actual vector note glyphs.

Run `lilypond -dbackend=svg -o rendered hello.ly`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Typeset a short original LilyPond score with the title Hello, World!.

## Toolchain

Compatible LilyPond 2.24; actual version to be recorded

## Commands and procedure

lilypond --svg -o build/hello hello.ly

## Expected result

SVG of the score contains the title Hello, World! and four original notes.

## Status

Syntax and behavior verification pending.

The goal is the score with a title, not vocal rendering of the text. No external score or redistributed font.

Remaining requirements:
- LilyPond/font/rendering toolchain not set up; compilation and SVG reading pending.

## Primary sources

- [https://lilypond.org/doc/v2.24/Documentation/learning/](https://lilypond.org/doc/v2.24/Documentation/learning/)
- [https://lilypond.org/doc/v2.24/Documentation/usage/command_002dline-usage](https://lilypond.org/doc/v2.24/Documentation/usage/command_002dline-usage)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ly` | [hello.ly](hello.ly), [driver.ly](variants/ily-225ac663/driver.ly) created; verification pending |
| `.ily` | [hello.ily](variants/ily-225ac663/hello.ily) created; verification pending |

</details>
