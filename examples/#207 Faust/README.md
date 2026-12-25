# #207 Faust

Canonical entry `Faust`, type `programming`, language_id `622529198`.

Generate a Faust DSP with thirteen constant ASCII channels and reconstruct the greeting from an actually computed audio frame.

## Toolchain and reproduction

Official Faust compiler extracted from Ubuntu package, Faust 2.70.3; GCC 13.3.0. Test environment: **Ubuntu 24.04 WSL2/Linux x86_64**.

Faust 2.70.3 and GNU G++ 13.3.0 on Ubuntu. For a locally extracted distribution, use LD_LIBRARY_PATH for the Faust libraries. The generated file and the binary remain in the build directory.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
faust -lang cpp -cn GreetingDSP -o build/GreetingDSP.h hello.dsp; g++ -std=c++17 -O2 -I build verify.cpp -o build/check; ./build/check
```

Expected result: Hello, World! and PASS of the assertions on the samples.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

verify.cpp provides the DSP architecture interfaces and invokes init/compute of the authentically generated code. It checks zero inputs, thirteen outputs and thirteen ASCII samples; it does not rewrite the DSP logic in C++.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Screenshot

![Screenshot of the Faust sample](verification/screenshot_20261224.png)

Complete block diagram drawn by the Faust 2.70.3 compiler. Each number is the code of one character of Hello, World!: 72 is H, 101 is e.

The image contains only a diagram of this project's program. Faust is made by GRAME and distributed under the GNU GPL 2.0 or later. The image is excluded from the project's MIT License. [Faust](https://faust.grame.fr/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/207.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784193), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://faustdoc.grame.fr/manual/syntax/](https://faustdoc.grame.fr/manual/syntax/)
- [https://faustdoc.grame.fr/manual/compiler/](https://faustdoc.grame.fr/manual/compiler/)
- [https://faustdoc.grame.fr/manual/architectures/](https://faustdoc.grame.fr/manual/architectures/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.dsp` | [hello.dsp](hello.dsp) verified |
