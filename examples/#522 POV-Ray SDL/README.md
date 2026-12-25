# #522 POV-Ray SDL

Canonical entry `POV-Ray SDL`, type `programming`, language_id `275`.

Evaluate an SDL string and render a small original POV-Ray scene.

## Toolchain and reproduction

Original POV-Ray SDL parser and renderer, POV-Ray 3.7.0.10 Ubuntu 3build4. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official POV-Ray 3.7.0.10, local SDL/runtime libraries.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
povray +Ihello.pov +Obuild/hello.png +W16 +H16 -D +FN
```

Expected result: The conforming result contains Hello, World!, according to the described scope.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The greeting is an actually evaluated #debug directive, in addition to the sphere/camera/light scene; it is not a comment.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Screenshot

![Screenshot of the POV-Ray SDL sample](verification/screenshot_20261224.png)

Complete image of the scene, rendered by POV-Ray 3.7.0.10. The greeting is not in the image: the sample writes Hello, World! as text during the rendering.

The image contains only this project's scene. POV-Ray is distributed under the GNU AGPL 3.0. The image is excluded from the project's MIT License. [POV-Ray](https://github.com/POV-Ray/povray/tree/v3.7.0.10).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/522.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784621), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- [https://www.povray.org/documentation/](https://www.povray.org/documentation/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.pov` | [hello.pov](hello.pov), [driver.pov](variants/inc-dd126fb7/driver.pov) created; verification pending |
| `.inc` | [hello.inc](variants/inc-dd126fb7/hello.inc) created; verification pending |
