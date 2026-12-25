# #384 LilyPond

## Verified on November 18, 2026

The original score was typeset by upstream LilyPond. The SVG contains the exact title and the actual vector note glyphs.

Run `lilypond -dbackend=svg -o rendered hello.ly`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

## Screenshot

![Screenshot of the LilyPond sample](verification/screenshot_20261224.png)

Complete score that GNU LilyPond 2.24.4 made from the sample, with its paper size set to A7. The empty part of the page was cut away.

The image contains only this project's score. LilyPond is distributed under the GNU GPL 3.0 or later. The image is excluded from the project's MIT License. [LilyPond](https://lilypond.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/384.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784178), [record with versions and SHA-256](verification/screenshot_20261224.json).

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
