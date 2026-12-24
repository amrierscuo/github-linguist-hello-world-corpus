# #229 GDShader

Compile a canvas_item shader and represent the 13 bytes of Hello, World! in grayscale bands.

## Real Verification

Official Godot 4.7.2; Mesa 25.2.8 llvmpipe OpenGL 4.5 software; Xvfb

```sh
LIBGL_ALWAYS_SOFTWARE=1 xvfb-run -a godot --path . --rendering-method gl_compatibility --rendering-driver opengl3 --audio-driver Dummy --script res://verify_render.gd -- res://hello.gdshader
```

**Syntax and semantics verified.** Official Godot 4.7.2 actually renders the CanvasItem with OpenGL 4.5 Mesa 25.2.8 llvmpipe, software backend. Readback of the 130x10 SubViewport: the 13 RGB samples match exactly the ASCII bytes of Hello, World!. The consumer of the .gdshaderinc variant also passes the same test. The V-Sync warning is kept in the log and does not alter the pixels; explicit Dummy audio.

[Log with commands, output and hashes](verification/render.json). The previous Dummy compiler test remains in [toolchain.json](verification/toolchain.json).

The pixels represent the bytes of the greeting in grayscale; this is the behavior of the sample, without text drawn by the driver.

![Pixels rendered by the shader](verification/rendered-main.png)

## Primary sources

- [https://docs.godotengine.org/en/stable/tutorials/shaders/shader_reference/shading_language.html](https://docs.godotengine.org/en/stable/tutorials/shaders/shader_reference/shading_language.html)
- [https://github.com/godotengine/godot/blob/4.7/servers/rendering/dummy/storage/material_storage.cpp](https://github.com/godotengine/godot/blob/4.7/servers/rendering/dummy/storage/material_storage.cpp)
- [https://docs.godotengine.org/en/stable/classes/class_subviewport.html](https://docs.godotengine.org/en/stable/classes/class_subviewport.html)
- [https://docs.godotengine.org/en/stable/classes/class_viewporttexture.html](https://docs.godotengine.org/en/stable/classes/class_viewporttexture.html)

## Extension coverage

Each suffix maintains its own test; the pending variants do not inherit verifications.

| Extension | File and status |
| --- | --- |
| `.gdshader` | [hello.gdshader](hello.gdshader), [consumer.gdshader](variants/ext-gdshaderinc-2e6764736861646572696e63/consumer.gdshader) syntax and behavior verified |
| `.gdshaderinc` | [hello.gdshaderinc](variants/ext-gdshaderinc-2e6764736861646572696e63/hello.gdshaderinc) syntax and behavior verified |
