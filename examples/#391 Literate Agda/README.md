# #391 Literate Agda

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with Agda 2.6.3 and GHC 9.4.7.

## Official run on December 25, 2026

Agda took the program out of the unchanged file, checked it against its standard library and compiled it with GHC:

```text
$ agda --guardedness -i /usr/share/agda-stdlib -i . --compile Hello.lagda
$ ./Hello
Hello, World!
```

A copy with the sentence inside the code block was refused: Parse error. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51840617014/job/160270354682) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limit:

- The sentence in the sample was Italian. It was translated into English on this day; the code is the same.

## Earlier run on November 18, 2026

The same versions of Agda and GHC ran the file with the Italian sentence. The output was the same. [Evidence](verification/native_20261118_main.json).

<details>
<summary>Original instructions and earlier status</summary>

Compile a literate Agda program that uses IO.Main to print the greeting.

## Toolchain

Compatible Agda and agda-stdlib; version to be recorded

## Commands and procedure

agda -i <agda-stdlib/src> --compile Hello.lagda; run the main compiled by toolchain Agda/GHC

## Expected result

Selected code blocks; main type accepted; the runtime prints Hello, World!.

## Status

Syntax and behavior verification pending.

Original literate LaTeX file with a code block; the standard library provides run/putStrLn and Main. A LaTeX compiler is not enough to verify Agda.

Remaining requirements:
- Agda/stdlib/GHC backend not available; type check and IO pending.

## Primary sources

- [https://agda.readthedocs.io/en/latest/tools/literate-programming.html](https://agda.readthedocs.io/en/latest/tools/literate-programming.html)
- [https://agda.github.io/agda-stdlib/v2.0/IO.html](https://agda.github.io/agda-stdlib/v2.0/IO.html)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lagda` | [Hello.lagda](Hello.lagda) verified |
