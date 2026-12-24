# #655 ShaderLab

## Verified on December 21, 2026 with Unity 6.7 LTS

The Unity Editor imported and compiled the unchanged `hello.shader` without errors. A material that uses it shows the color property as `Hello, World!`, and drawing with the pass gives exactly the color set in the file. A broken copy was rejected by the shader compiler. [Evidence](verification/native_20261221_unity_6000_7.json).

![Unity Editor with the material in the Inspector](verification/native_20261221_unity_editor.png)

To repeat it, put `hello.shader` in the `Assets` folder of a Unity project, create a material with the shader `Corpus/Hello World` and select it. The Inspector shows the property. The [check script](verification/CorpusVerify.cs.txt) used here also draws with it.

## Earlier run on November 19, 2026 (ShaderLabParser with glslang, unofficial, superseded)

The headless parser resolved the exact greeting as the display label of the typed _Color material property and verified its default RGBA values. The pass uses an HLSL fragment program whose emitted SPIR-V loads the matching property and writes it to the output.

Run `inspect_shader hello.shader; glslangValidator -D -V -S frag -e frag bound.frag.hlsl; spirv-val bound.spv`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Load a ShaderLab shader with a greeting property in the material inspector.

## Toolchain

Unity ShaderLab compiler/editor

## Procedure

Import hello.shader into a Unity project compatible with fixed-function shaders; create a material and check the property.

## Expected result

Hello, World!

## Status

Syntax and behavior verified on 2026-12-21 (see the top of this page).

The format goal is the property named Hello, World! and the pass that consumes the color, not visible text in the rendering.

Remaining requirements:
- None.

## Primary sources

- [https://docs.unity3d.com/Manual/SL-Properties.html](https://docs.unity3d.com/Manual/SL-Properties.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.shader` | [hello.shader](hello.shader) syntax and behavior verified |

</details>
