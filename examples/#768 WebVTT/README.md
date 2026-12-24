# #768 WebVTT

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

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.vtt` | [hello.vtt](hello.vtt) verified |
