# #828 pkg-config

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with pkg-config 0.29.2.

## Official run on December 24, 2026

freedesktop.org publishes the original pkg-config. Version 0.29.2 was built from its archive and read the unchanged file:

```text
$ pkg-config --validate hello
$ pkg-config --variable=greeting hello
Hello, World!
```

A copy without its version line was refused. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on October 8, 2026 (unofficial, not counted)

The program used then calls itself pkg-config 1.8.1, but it is pkgconf, an independent replacement. It read the same value. [Evidence](verification/result.json).

## Checks of the other extensions

- `.pc.in`: Native CMake configured the original pkg-config template with its documented prefix/version. The genuine pkg-config consumer read greeting=Hello, World!, version 1.0.0 and prefix /corpus/example from the generated metadata, using only an isolated package search directory. [Evidence](verification/native_20261105_batch_2e70632e696e.json).

<details>
<summary>Earlier instructions and evidence</summary>

Read pkg-config metadata and the greeting variable.

## Toolchain

pkg-config 1.8.1

## Procedure

PKG_CONFIG_PATH=<absolute folder> pkg-config --validate hello; pkg-config --variable=greeting hello

## Expected result

Hello, World!

## Status

syntax and behavior verified.

The library is illustrative: Libs/Cflags empty. pkg-config checks the file and really resolves the greeting variable; no invented library is searched for.

Real check 2026-10-08T13:48:50.733718+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://people.freedesktop.org/~dbn/pkg-config-guide.html](https://people.freedesktop.org/~dbn/pkg-config-guide.html)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pc` | [hello.pc](hello.pc) verified |
| `.pc.in` | [hello.pc.in](variants/pc-in-477d8206/hello.pc.in) syntax and behavior verified |
