# #768 WebVTT

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with W3C webvtt.js.

## Official run on December 24, 2026

The W3C publishes the WebVTT standard and this parser and validator for it:

```text
$ node check.cjs hello.vtt
cue greeting, 0 s to 2 s: Hello, World!
```

A copy with a broken arrow between the times was refused with three errors. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limits:

- The subtitle was read, not shown over a video.
- check.cjs is a few lines in the [check script](../../tools/official/768.sh) that print what the parser returns.

## Reference run on October 8, 2026 (unofficial, not counted)

webvtt-py 0.5.1, an independent Python reader, read the same subtitle. [Evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `WebVTT`, type `data`, language_id `658679714`.

Original WebVTT subtitle, identifier greeting: `Hello, World!` in the interval from 0 to 2 seconds.

## Toolchain and reproduction

webvtt-py / Python 3.13.9, 0.5.1. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Python 3.13.9 and webvtt-py 0.5.1 in an isolated environment.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py
```

Expected result: Hello, World! and PASS for the cue from 0 to 2 seconds.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The existing WebVTT decoder reads the cue; the driver checks the times and the text. The test covers the data model of the caption, without attesting the rendering of a player.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.w3.org/TR/webvtt1/](https://www.w3.org/TR/webvtt1/)
- [https://github.com/glut23/webvtt-py](https://github.com/glut23/webvtt-py)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.vtt` | [hello.vtt](hello.vtt) verified |
