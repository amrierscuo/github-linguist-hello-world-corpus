# #010 ALGOL

## Verified on November 18, 2026

JFF compiled the unchanged ALGOL 60 program from its own native toolchain and the executable printed the greeting. The raw output retains the trailing NUL emitted by this runtime.

Run `jff-algol hello.alg; ./hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification.log).

<details>
<summary>Earlier instructions and evidence</summary>

`hello.alg` is an ALGOL 60 program for the **jff-algol** dialect and I/O
environment, which uses `outstring` and `newline` on channel 1. The
expected output is a `Hello, World!` line. The canonical entry uses `source.algol60`;
for this reason the example adopts ALGOL 60 and explicitly declares the I/O environment.

## Toolchain and commands

It requires jff-algol by Jan van Katwijk, its prelude and runtime, and a C
compiler in its Linux or Cygwin environment. From the example folder:

```sh
jff-algol hello.alg
./hello
```

The driver translates `hello.alg` into C, compiles and links the `hello` executable.
To perform only the front-end translation: `jff-algol -o hello.alg`.
Follow the manual to configure jff-algol and runtime paths.

## Status

created; syntax and behavior **not verified**. There are no jff-algol or
its C/Cygwin toolchain in the PATH of the environment.
The sources document the syntax and the procedures of the author; this review of the sources
does not replace compilation. See `verification.log`.

## Primary source

- [jff-algol author's manual, kept in the ALGOL archive](https://gtoal.com/languages/algol60/jff-algol-60-compiler/doc/jff-manual.pdf)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.alg` | [hello.alg](hello.alg) Syntax and behavior verified |

</details>
