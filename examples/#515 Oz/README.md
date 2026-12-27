# #515 Oz

## Verification status

Syntax and behavior: **verified** on December 27, 2026 with Mozart 2.0.1 and its programming interface.

## Official run on December 27, 2026

Mozart's own programming interface opened the unchanged file and fed it to the compiler, as a person does with the command Feed Buffer. The Browser window opened and showed 'Hello, World!', as the picture shows. The compiler wrote:

```text
\insert 'hello.oz'
% -------------------- accepted
```

The compiler refused a copy without the closing brace: parse error. The run was on a GitHub-hosted Ubuntu 24.04 runner. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/52119836674/job/161161956325), [check script](../../tools/official/515.sh) and [commands, output and SHA-256](verification/native_20261227_official.json).

Limits:

- The greeting was read by eye in the picture: the Browser writes only into its window.
- The sample was corrected on this day. It gave the Browser a string in double quotes. In Oz that is a list of numbers, and the Browser showed thirteen numbers. The greeting is now an atom, in single quotes, and the Browser shows it with its quotes.
- For the picture, the check first set the size of the Browser window and of its letters.

!['Hello, World!' in the Oz Browser window](verification/native_20261227_official.png)

Complete Browser window of Mozart 2.0.1, with its text size set to 24. It shows the greeting of the sample as an atom, in single quotes.

Mozart, © 2011-2012 Université catholique de Louvain, BSD 2-Clause License. The full notice is kept with the image. The image is excluded from the project's MIT License. [Mozart notice](../../site/screenshots/Mozart-BSD-2-Clause.txt).

## Earlier run on November 18, 2026 (not counted)

Mozart ran the former version of the sample inside a test program that sent the text to the console, so nobody saw what the Browser shows. [Evidence](verification/native_20261118_main.json).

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

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.oz` | [hello.oz](hello.oz) Syntax and behavior verified |
