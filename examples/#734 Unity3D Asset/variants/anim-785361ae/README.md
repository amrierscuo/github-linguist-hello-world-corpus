# Unity3D Asset: variant .anim

This example is a native Unity YAML asset of type `AnimationClip` (classID `74`), adapted from a real file in the primary repository `Unity-Technologies/2d-techdemos`, published by Unity Technologies. The greeting is the value of the `m_Name` property, viewable in the Inspector: it is not a promise of console printing or of text drawn by the asset.

The only change to the asset's bytes is `explosion` → `"Hello, World!"` in the `m_Name` field. The original curves, properties, references, identifiers and serialization versions are preserved. The provenance is anchored to commit `6593d544df2ea598e51f5cf1d7165d5ed42ceba7`, with SHA256 of the original and a comparison of the Git blob with the upstream tree. No asset of a different type is renamed to .anim.

Expected toolchain: Unity Editor; version declared by the upstream project `6000.3.3f1`. The Editor was not run here. Syntax verified: **false**. Semantics verified: **false**. The provenance checks in `verification/provenance.json` are byte and hash comparisons, not verifications by the Unity parser.

Provisional verification procedure: In compatible separate Unity project, import hello.anim; check in the inspector the type AnimationClip and name == "Hello, World!".

Expected result: an `AnimationClip` object called `Hello, World!`. Dependencies to resolve in the Unity environment: Sprite maker and original atlas with GUID 195d2ebbbf668124ab3fa9932a849bcb: the original graphics are not included in this example.

License: `MIT`. `LICENSE_UPSTREAM.md` retains without modification the copyright and license text published by the repository. The notice MIT remains included with this adapted copy.

Primary sources:

- [Original asset, immutable commit](https://github.com/Unity-Technologies/2d-techdemos/blob/6593d544df2ea598e51f5cf1d7165d5ed42ceba7/Assets/Tilemap/Destructible/Explosion/explosion.anim)
- [Original license](https://github.com/Unity-Technologies/2d-techdemos/blob/6593d544df2ea598e51f5cf1d7165d5ed42ceba7/LICENSE.md)
- [Unity text format](https://docs.unity3d.com/Manual/FormatDescription.html)
- [AnimationClip type](https://docs.unity3d.com/ScriptReference/AnimationClip.html)
