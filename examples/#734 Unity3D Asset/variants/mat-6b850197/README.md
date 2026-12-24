# Unity3D Asset: variant .mat

This example is a native Unity YAML asset of type `Material` (classID `21`), adapted from a real file in the primary repository `Unity-Technologies/ml-agents`, published by Unity Technologies. The greeting is the value of the `m_Name` property, visible in the Inspector: it is not a promise of console printing or of text drawn by the asset.

The only change to the asset bytes is `UIDefault` → `"Hello, World!"` in the `m_Name` field. Original curves, properties, references, identifiers and serialization versions are preserved. Provenance is anchored to commit `2f97e1cbb408fe40169b720aa82a46f3f8a0a8e9`, with SHA256 of the original and comparison of the Git blob with the upstream tree. No asset of a different type is renamed as .mat.

Intended toolchain: Unity Editor; version declared by the upstream project `6000.0.77f1`. The Editor was not run here. Syntax verified: **false**. Semantics verified: **false**. The provenance checks in `verification/provenance.json` are byte and hash comparisons, not Unity parser verifications.

Provisional verification procedure: In compatible separate Unity project, import hello.mat; check in the Inspector the Material type and name == "Hello, World!".

Expected result: a `Material` object called `Hello, World!`. Dependencies to resolve in the Unity environment: Shader is the built-in Unity fileID 10782, GUID 0000000000000000f000000000000000; resolution to be checked in the library of the original Editor.

License: `Apache-2.0`. `LICENSE_UPSTREAM.md` without modification retains the copyright and license text published by the repository. The full text Apache-2.0 is included in LICENSE-APACHE-2.0.txt.

Primary sources:

- [Original asset, immutable commit](https://github.com/Unity-Technologies/ml-agents/blob/2f97e1cbb408fe40169b720aa82a46f3f8a0a8e9/Project/Assets/ML-Agents/Examples/SharedAssets/Materials/UIDefault.mat)
- [Original license](https://github.com/Unity-Technologies/ml-agents/blob/2f97e1cbb408fe40169b720aa82a46f3f8a0a8e9/LICENSE.md)
- [Unity text format](https://docs.unity3d.com/Manual/FormatDescription.html)
- [Material type](https://docs.unity3d.com/ScriptReference/Material.html)
