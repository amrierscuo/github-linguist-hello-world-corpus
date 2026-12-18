# #734 Unity3D Asset

## Verification status

Syntax and behavior: **pending**. The Unity Editor, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The UnityParser 1.0.0 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

The Unity-specific reader resolved both serialized Unity object types and their reciprocal local file IDs, then read back the exact GameObject name from the original asset.

Run `python check.py`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Upload an original Unity scene with GameObject greeting.

## Toolchain

Unity scene YAML reader/editor

## Procedure

Import hello.unity into a Unity project and control the GameObject Hello, World! with Transform.

## Expected result

Hello, World!

## Status

Syntax and behavioral verification pending.

The goal is the name of the object in the hierarchy, not a UI rendered text; no GUID or external scripts are inserted.

Remaining requirements:
- Unity editor/scene loader unavailable; compatibility of serialized pending fields.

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
| `.unity` | [hello.unity](hello.unity) created; verification pending (unofficial reference run only) |

</details>
