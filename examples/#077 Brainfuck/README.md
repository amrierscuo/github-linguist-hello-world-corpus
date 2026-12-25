# #077 Brainfuck

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Urban Müller's interpreter bfi.

## Official run on December 24, 2026

Urban Müller created Brainfuck and published this small C interpreter together with his Amiga compiler. GCC built it on Linux, and it ran the unchanged file:

```text
$ gcc -std=gnu99 -w -o bfi bfi.c chkabort.c
$ ./bfi hello.bf
Hello, World!
```

Every sequence of characters is valid Brainfuck, so no copy can be refused. A copy without the first plus sign printed Gdkkn+Vnqkc instead, each character one place lower. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738506521) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- The program calls chkabort, an Amiga function that looks for Ctrl-C. Linux has none, so the [check script](../../tools/official/077.sh) adds an empty one.

## Reference run on October 8, 2026 (unofficial, not counted)

fabianishere/brainfuck 2.7.3, an independent interpreter in C, printed the same text. This page called it original by mistake. [Evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry from the corpus's `reference/languages.yml`. The reference and its order remain unchanged. The source was written for this example.

## Goal

Run an original Brainfuck program that emits Hello, World! and a newline.

The program uses one cell and arithmetic changes between successive ASCII codes. The verification uses the native parser and interpreter of the upstream project; it does not use an interpreter written for this corpus.

## Toolchain and reproduction

fabianishere/brainfuck 2.7.3, an independent C interpreter compiled with GNU C

Command from the example folder, with the toolchain indicated available in the PATH. Run the build in a temporary copy to keep the generated files out of the corpus.

```text
Compile the upstream interpreter with the optional editline dependency disabled.
```

```text
brainfuck hello.bf
```

## Expected result and status

exact stdout Hello, World! followed by newline; exit 0.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records actual commands, versions/origin of the toolchain, exit codes, stdout/stderr and SHA-256 of the tested sources.

## Primary sources

- https://github.com/fabianishere/brainfuck

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.b` | [hello.b](variants/ext-b-2e62/hello.b) created; verification pending |
| `.bf` | [hello.bf](hello.bf) verified |
