# GLSL .rchit

Original stage `rchit`. File: `hello.rchit`.

Status: syntax verified, behavior pending.

From this folder, with the tools installed and a temporary output outside the corpus:

```sh
glslangValidator -V --target-env vulkan1.2 -S rchit hello.rchit -o <output>/hello.spv
spirv-val --target-env vulkan1.2 <output>/hello.spv
```

Execution of the rchit stage in the Vulkan pipeline is still pending; SPIR-V compilation and validation succeeded for this file.

[Actual log](../../verification/opengl_native.json) records versions, UTC timestamp, commands, exit codes, stdout/stderr, source SHA256 and per-file results. The shader bytes are unchanged. [Main procedure](../../README.md).

Sources: [GLSL](https://registry.khronos.org/OpenGL/specs/gl/GLSLangSpec.4.50.pdf), [glslang](https://github.com/KhronosGroup/glslang), [SPIRV-Tools](https://github.com/KhronosGroup/SPIRV-Tools).
