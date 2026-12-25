# #667 Slint

## Verified on November 18, 2026

The native Slint runtime loaded the untouched component. Its message property and its rendered text in a private framebuffer both matched the greeting.

Run `xvfb-run -a node check.mjs; tesseract frame.png stdout --psm 11`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

## Screenshot

![Screenshot of the Slint sample](verification/screenshot_20261224.png)

Complete content of the window, drawn by the viewer of Slint 1.19.0 at double size. The recorded test used the Slint package for Node.js with the same version number.

The image contains only this project's text. Slint, by SixtyFPS GmbH, was used under the GNU GPL 3.0. The image is excluded from the project's MIT License. [Slint](https://slint.dev/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/667.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784639), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile a Slint component with Message and Text properties bound to the greeting.

Canonical type `markup`, language_id `119900149`.

Suggested toolchain: Slint compiler/interpreter.

From the example directory:

```sh
slint-viewer hello.slint
```

Expected result: component accepted and display of the greeting.

For visual behavior, the UI backend is used. The corpus does not open windows during a syntax check.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [Slint language](https://docs.slint.dev/latest/docs/slint/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.slint` | [hello.slint](hello.slint) Syntax and behavior verified |

</details>
