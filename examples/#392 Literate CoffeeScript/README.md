# #392 Literate CoffeeScript

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with CoffeeScript 2.7.0.

## Official run on December 25, 2026

The compiler of the CoffeeScript project took the code out of the unchanged file, and Node.js ran it:

```text
$ npm install
$ npx coffee hello.litcoffee
Hello, World!
```

A copy without the closing quote was refused (error: missing "), and so was a copy with the sentence indented like code. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51840617014/job/160270354682) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limit:

- The sentence in the sample was Italian. It was translated into English on this day; the code is the same.

## Earlier run on October 8, 2026

The same compiler ran on Windows with the Italian sentence in the file. The output was the same. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile indented code in a Literate CoffeeScript document and print the greeting.

## Toolchain

coffeescript 2.7.0; Node 22.20.0

## Commands and procedure

npm install; npx coffee hello.litcoffee

## Expected result

Extra text ignored, indented code compiled; stdout Hello, World! plus newline.

## Status

syntax and behavior verified.

The .litcoffee format is recognized by the official compiler; execution on the Node runtime is real. The block is not extracted manually to count the verification.

Actual verification of 2026-10-08T12:48:17.110423+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://coffeescript.org/#literate](https://coffeescript.org/#literate)
- [https://github.com/jashkenas/coffeescript](https://github.com/jashkenas/coffeescript)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.litcoffee` | [hello.litcoffee](hello.litcoffee) verified |
| `.coffee.md` | [hello.coffee.md](variants/coffee-md-862b0193/hello.coffee.md) created; verification pending |
