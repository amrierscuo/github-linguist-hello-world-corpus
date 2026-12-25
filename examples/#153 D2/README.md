# #153 D2

The canonical entry and order come from the corpus's `reference/languages.yml`. Sources and fixtures are original; any dumps or bundles come from the stated tools.

## Goal

Render a D2 node whose label is Hello, World!.

The source declares a rectangle node with a label. The original D2 compiler/renderer interprets the file and generates SVG; the label is actual text in the XML output. The generated SVG is not included in the corpus.

## Toolchain and reproduction

D2 0.9.0, official Linux amd64 distribution

Commands in the example folder with the toolchain available in PATH. Use a temporary copy: databases, objects, audio and other test outputs do not belong in the corpus.

```text
d2 hello.d2 hello.svg
```

```text
Check the label in the generated SVG.
```

## Expected result and status

The renderer exits 0 and the SVG contains the Hello, World! text.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records versions and provenance, SHA-256 of the source, actual commands, exit, stdout and stderr normalized.

## Screenshot

![Screenshot of the D2 sample](verification/screenshot_20261224.png)

Complete diagram drawn by D2 0.9.0.

The image contains only this project's diagram. D2 is distributed under the Mozilla Public License 2.0. The image is excluded from the project's MIT License. [D2](https://d2lang.com/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/153.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784126), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- https://d2lang.com/tour/hello-world/
- https://d2lang.com/tour/text/
- https://github.com/d2lang/d2/releases/tag/v0.9.0

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.d2` | [hello.d2](hello.d2) verified |
