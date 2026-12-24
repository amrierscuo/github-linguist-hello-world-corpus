# Unity3D Asset: variant .mask

This example is a native Unity YAML asset of type `AvatarMask` (classID `319`), adapted from a real file in the primary repository `giacomelli/unity-avatar-mask-and-animation-layers`, published by Diego Giacomelli, author of the original tutorial. The greeting is the value of the `m_Name` property, visible in the Inspector: it is not a promise of console printing or of text drawn by the asset.

The only change to the asset bytes is `UpperBody` → `"Hello, World!"` in the `m_Name` field. Original curves, properties, references, identifiers and serialization versions are preserved. Provenance is anchored to commit `1f267607f39ef842a991972e386b1ca2243408b1`, with SHA256 of the original and comparison with SHA256 of the independently retrieved original. No asset of a different type is renamed as .mask.

Intended toolchain: Unity Editor; version declared by the upstream project `2019.1.3f1`. The Editor was not run here. Syntax verified: **false**. Semantics verified: **false**. The provenance checks in `verification/provenance.json` are byte and hash comparisons, not Unity parser verifications.

Provisional verification procedure: In compatible separate Unity project, import hello.mask; check in the inspector the type AvatarMask and name == "Hello, World!".

Expected result: an `AvatarMask` object called `Hello, World!`. Dependencies to resolve in the Unity environment: the original AvatarMask file contains no external rig/mesh references (m_Elements: []); the actual masking should be tried with an Avatar in its Unity project.

License: `MIT`. `LICENSE_UPSTREAM.md` retains without modification the copyright and license text published by the repository. The notice MIT remains included with this adapted copy.

Primary sources:

- [Original asset, immutable commit](https://github.com/giacomelli/unity-avatar-mask-and-animation-layers/blob/1f267607f39ef842a991972e386b1ca2243408b1/avatar-mask-complete/Assets/_Tutorial/Animations/UpperBody.mask)
- [Original license](https://github.com/giacomelli/unity-avatar-mask-and-animation-layers/blob/1f267607f39ef842a991972e386b1ca2243408b1/LICENSE)
- [Unity text format](https://docs.unity3d.com/Manual/FormatDescription.html)
- [AvatarMask type](https://docs.unity3d.com/ScriptReference/AvatarMask.html)

The author’s primary source explains the creation of this AvatarMask via Assets/Create/Avatar Mask. This fixture retains the author’s MIT license; it does not include other files, models or tutorial animations.

- [Original tutorial by the author](https://diegogiacomelli.com.br/unity-avatar-mask-and-animation-layers/)
