# #101 CWeb

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with CTANGLE 4.8 and GCC 13.3.0.

## Official run on December 24, 2026

CWEB is by Donald E. Knuth and Silvio Levy. CTANGLE took the C program out of the unchanged file, GCC compiled it, and the program ran:

```text
$ ctangle hello.w
$ gcc -std=c11 -Wall -Wextra hello.c -o hello
$ ./hello
Hello, World!
```

A copy without a closing quote was refused: String didn't end. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738506521) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- The title and the sentence in the sample were Italian. They were translated into English on this day; the C code is the same.

## Screenshot

![Screenshot of the CWeb sample](verification/screenshot_20261224.png)

First page of the sample, typeset by CWEAVE 4.8 and pdfTeX of TeX Live 2023. The empty part of the page was cut away.

The image contains only this project's typeset sample. CWEB is by Donald E. Knuth and Silvio Levy. The image is excluded from the project's MIT License. [CWEB](https://www-cs-faculty.stanford.edu/~knuth/cweb.html).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/101.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507333), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Earlier run on October 8, 2026

CTANGLE of MiKTeX and GCC 13.3.0 built and ran the version with the Italian text, with the same output. [Evidence](verification/verification.log).

<details>
<summary>Earlier instructions and evidence</summary>

Extract a C program from the CWEB source, compile it and print Hello, World! followed by LF.

Canonical type: `programming`; `language_id`: `657332628`.

Toolchain provided: CWEB 4.x (ctangle) and C compiler compliant with C11.

From the example folder, depending on the PATH:

```sh
ctangle hello.w
cc -std=c11 -Wall -Wextra hello.c -o hello
./hello
```

Expected result: exact stdout `Hello, World!\n`, exit code 0.

The ctangle check covers the .w source; C compilation checks the extracted code. Typesetting with cweave/TeX is a separate step.

Recorded status: syntax verified; behavior verified. Tried toolchain: MiKTeX CTANGLE (version banner in log) + GCC 13.3.0 on WSL Ubuntu 24.04. See [log](verification/verification.log).

Primary sources or original references of the project:

- [CWEB — Knuth and Levy](https://www-cs-faculty.stanford.edu/~knuth/cweb.html)
- [CWEB implementation](https://github.com/ascherer/cweb)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.w` | [hello.w](hello.w) verified |
