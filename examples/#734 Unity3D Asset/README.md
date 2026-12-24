# #734 Unity3D Asset

## Verified on December 21, 2026 with Unity 6.7 LTS

The Unity Editor opened `hello.unity` and shows one object named `Hello, World!`, with its Transform. [Evidence](verification/native_20261221_unity_6000_7.json).

![Unity Editor with the scene in the Hierarchy](verification/native_20261221_unity_editor.png)

This run corrected the sample. The earlier file did not state a format version, so Unity read the object as version 1, below the minimum it supports (6), and dropped its name. The line `serializedVersion: 6` fixes it. The earlier file was kept as a control and still loses its name.

To repeat it, put `hello.unity` in the `Assets` folder of a Unity project and open it. The Hierarchy shows the object.

## Earlier run on November 18, 2026 (UnityParser, on the file before the correction, unofficial, superseded)

The Unity-specific reader resolved both serialized Unity object types and their reciprocal local file IDs, then read back the exact GameObject name from the original asset.

Run `python check.py`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Load an original Unity scene with the greeting GameObject.

## Toolchain

Unity scene YAML reader/editor

## Procedure

Import hello.unity into a Unity project and check the GameObject Hello, World! with Transform.

## Expected result

Hello, World!

## Status

Syntax and behavior verified on 2026-12-21 (see the top of this page).

The goal is the name of the object in the hierarchy, not text rendered in a UI; no GUID or external scripts are inserted.

Remaining requirements:
- None for the main sample; the variants are still pending.

## Primary sources

- [https://docs.unity3d.com/Manual/FormatDescription.html](https://docs.unity3d.com/Manual/FormatDescription.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.anim` | [hello.anim](variants/anim-785361ae/hello.anim) created; verification pending |
| `.asset` | [hello.asset](variants/asset-1e16658f/hello.asset) created; verification pending |
| `.mask` | [hello.mask](variants/mask-6a9aba18/hello.mask) created; verification pending |
| `.mat` | [hello.mat](variants/mat-6b850197/hello.mat) created; verification pending |
| `.meta` | [greeting.asset.meta](variants/meta-e10ebe20/greeting.asset.meta) created; verification pending |
| `.prefab` | [hello.prefab](variants/prefab-3814199a/hello.prefab) created; verification pending |
| `.unity` | [hello.unity](hello.unity) syntax and behavior verified |

</details>
