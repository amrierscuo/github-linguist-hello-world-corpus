# GLSL .fshader

Original stage `frag`. File: `hello.fshader`.

Status: syntax and behavior verified in OpenGL.

From this folder, with the tools installed and a temporary output outside the corpus:

```sh
glslangValidator -V --target-env vulkan1.2 -S frag hello.fshader -o <output>/hello.spv
spirv-val --target-env vulkan1.2 <output>/hello.spv
```

verified native execution separately for this file. With Python, ModernGL 5.12.0, glcontext 3.0.0 and EGL/Mesa available:

```sh
LIBGL_ALWAYS_SOFTWARE=1 python ../../verification/render_opengl.py --stage frag hello.fshader
```

Exact RGB8 readback of the 13 ASCII code points.

[Actual log](../../verification/opengl_native.json) records versions, UTC timestamp, commands, exit codes, stdout/stderr, source SHA256 and per-file results. The shader bytes are unchanged. [Main procedure](../../README.md).

Sources: [GLSL](https://registry.khronos.org/OpenGL/specs/gl/GLSLangSpec.4.50.pdf), [glslang](https://github.com/KhronosGroup/glslang), [SPIRV-Tools](https://github.com/KhronosGroup/SPIRV-Tools).
