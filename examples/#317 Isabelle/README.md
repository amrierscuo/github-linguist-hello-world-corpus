# #317 Isabelle

## Verified on November 18, 2026

Isabelle checked the original ROOT session and theorem. The standard session log recorded evaluation of the original greeting value.

Run `isabelle build -v -D . Hello; isabelle build_log -v Hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

## Screenshot

![Screenshot of the Isabelle sample](verification/screenshot_20261224.png)

Complete window of Isabelle2025-1 with its jEdit editor. The Output panel at the bottom shows the value of the greeting. The other panels were closed. The recorded test ran the same version without a window.

Isabelle, © 1986-2025 University of Cambridge, Technische Universität München and contributors, BSD 3-Clause License. The full notice is kept with the image. The jEdit editor is under the GNU GPL 2.0 or later. Icons: Tango (public domain) and IntelliJ IDEA (Apache License 2.0). The image is excluded from the project's MIT License. [Isabelle notice](../../site/screenshots/Isabelle-BSD-3-Clause.txt), [GNU GPL 2.0](../../site/screenshots/licenses/GPL-2.0.txt), [Apache License 2.0](../../site/screenshots/licenses/Apache-2.0.txt), [Isabelle](https://isabelle.in.tum.de/), [jEdit and its source](https://www.jedit.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/317.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507395), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Define greeting in Isabelle/HOL, prove its value and evaluate it.

## Toolchain

Isabelle/HOL; version to be recorded

## Commands and procedure

isabelle build -D. Hello; or open Hello.thy in Isabelle/jEdit and check value greeting

## Expected result

Theory accepted, lemma greeting_correct proved; value returns the string Hello, World!.

## Status

Syntax and behavior verification pending.

The original example uses a HOL string, definition, test with simp and value command; the goal is an evaluation/proof, not console output of a generic program. ROOT provides context.

Remaining requirements:
- Isabelle and HOL image not available; type check/proof/value pending.

## Primary sources

- [https://isabelle.in.tum.de/doc/tutorial.pdf](https://isabelle.in.tum.de/doc/tutorial.pdf)
- [https://isabelle.in.tum.de/doc/isar-ref.pdf](https://isabelle.in.tum.de/doc/isar-ref.pdf)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.thy` | [Hello.thy](Hello.thy) Syntax and behavior verified |

</details>
