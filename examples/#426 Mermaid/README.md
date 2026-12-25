# #426 Mermaid

Parse a Mermaid diagram and read the label of the greeting node from the parser database.

Canonical type `markup`, language_id `385992043`.

Suggested toolchain: Node.js 22, Mermaid and jsdom.

From the example directory:

```sh
node verify.cjs
```

Expected result: one greeting node with text Hello, World!; stdout greeting and LF.

The goal is to interpret the graph and label with the original engine. It does not certify SVG geometry or rendering of a browser.

Recorded status: syntax verified; behavior verified. Toolchain: Node.js 22.20.0 + Mermaid 11.12.0 + jsdom 26.1.0. [Log](verification/result.json).

Sources:

- [Mermaid — flowchart](https://mermaid.js.org/syntax/flowchart.html)
- [Mermaid — API](https://mermaid.js.org/config/usage.html)

Install the dependencies in a separate directory:

```sh
npm install --ignore-scripts --no-audit --no-fund mermaid@11.12.0 jsdom@26.1.0
```

## Screenshot

![Screenshot of the Mermaid sample](verification/screenshot_20261224.png)

Complete diagram drawn by Mermaid 11.12.0. The recorded test ran on Windows and read the diagram without drawing it.

The image contains only this project's diagram. Mermaid is distributed under the MIT License. The image is excluded from the project's MIT License. [Mermaid](https://mermaid.js.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/426.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784334), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mmd` | [hello.mmd](hello.mmd) verified |
| `.mermaid` | [hello.mermaid](variants/mermaid-4637b47f/hello.mermaid) created; verification pending |
