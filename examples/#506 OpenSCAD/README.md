# #506 OpenSCAD

## Verified on November 18, 2026

OpenSCAD evaluated the original text argument and generated hundreds of actual mesh vertices on both planes of the specified one-unit extrusion.

Run `openscad -o hello.csg hello.scad; openscad -o hello.stl hello.scad`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

## Screenshot

![Screenshot of the OpenSCAD sample](verification/screenshot_20261224.png)

Complete image of the model, drawn by OpenSCAD 2021.01 with its Nature colors. The empty background was cut down to a small margin.

The image contains only this project's model. OpenSCAD is distributed under the GNU GPL 2.0 or later. The image is excluded from the project's MIT License. [OpenSCAD](https://openscad.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/506.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784381), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Generate a three-dimensional greeting text with OpenSCAD.

Canonical type `programming`, language_id `266`.

Suggested toolchain: OpenSCAD CLI with fonts available.

From the example directory:

```sh
openscad -o hello.stl hello.scad
```

Expected result: geometry compilation successful and extruded text Hello, World!.

The goal requires the geometric engine, not only to recognize the string in the source.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [OpenSCAD text](https://openscad.org/cheatsheet/)
- [OpenSCAD manual text](https://en.wikibooks.org/wiki/OpenSCAD_User_Manual/Text)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.scad` | [hello.scad](hello.scad) Syntax and behavior verified |

</details>
