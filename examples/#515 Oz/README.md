# #515 Oz

## Verified on November 18, 2026

Mozart evaluated the exact expression in a headless harness. The harness sent Browse’s actual argument to the standard console reporter and observed the greeting.

Run `ozc -x check.oz -o hello-oz; ozengine hello-oz`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

## Screenshot

![Screenshot of the Oz sample](verification/screenshot_20261224.png)

Complete Browser window of Mozart 2.0.1, with its text size set to 24. The Strings option is on, so the greeting appears as text and not as a list of numbers. The recorded test ran the same version without a window.

Mozart, © 2011-2012 Université catholique de Louvain, BSD 2-Clause License. The full notice is kept with the image. The image is excluded from the project's MIT License. [Mozart notice](../../site/screenshots/Mozart-BSD-2-Clause.txt), [Mozart](https://github.com/mozart/mozart2).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/515.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784539), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Show the greeting in Mozart Oz's Browser.

Canonical type `programming`, language_id `270`.

Expected toolchain: Mozart Oz runtime and Browser.

From the example directory:

```sh
ozengine hello.oz
```

Expected result: Browser shows the string Hello, World!.

Browse is a view in the runtime, not a guaranteed stdout print.

Initial state: created; syntax and behavioral verification pending. Mozart runtime unavailable.

Sources:

- [Mozart Oz tutorial](https://mozart.github.io/mozart-v1/doc-1.4.0/tutorial/index.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.oz` | [hello.oz](hello.oz) Syntax and behavior verified |

</details>
