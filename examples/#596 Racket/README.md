# #596 Racket

Run a Racket module and print the greeting.

Canonical type `programming`, language_id `316`.

Suggested toolchain: Racket.

From the example directory:

```sh
racket hello.rkt
```

Expected result: stdout Hello, World! and a newline.

Basic module without external dependencies.

Recorded status: syntax verified; behavior verified. Toolchain: Racket 8.18 native Windows portable. [Log](verification/result.json).

Sources:

- [Racket displayln](https://docs.racket-lang.org/reference/Writing.html)

## Screenshot

![Screenshot of the Racket sample](verification/screenshot_20261224.png)

Complete window of DrRacket 8.18 after it ran the sample, with its text size set to 14. The greeting is in the lower part. The recorded test ran the same version on Windows, without DrRacket.

Racket and DrRacket, by the Racket project, MIT License or Apache License 2.0. The MIT License is kept with the image. The image is excluded from the project's MIT License. [Racket notice](../../site/screenshots/Racket-MIT.txt), [Racket](https://racket-lang.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/596.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784452), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.rkt` | [hello.rkt](hello.rkt) verified |
| `.rktd` | [hello.rktd](variants/rktd-18ea1173/hello.rktd) syntax and behavior verified |
| `.rktl` | [hello.rktl](variants/rktl-c9a39abc/hello.rktl) syntax and behavior verified |
| `.scrbl` | [hello.scrbl](variants/scrbl-ba477af2/hello.scrbl) created; verification pending |

## Additional extension verification

- `.rktd`: verified on November 4, 2026. [Evidence](verification/native_20261104_596_variants_result.json).
- `.rktl`: verified on November 4, 2026. [Evidence](verification/native_20261104_596_variants_result.json).
