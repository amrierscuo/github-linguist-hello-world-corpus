# 0613: RenderScript: `.rsh`

Header RenderScript C-like with constant data, included by a companion kernel.

Origin: original example written for the role of this suffix.

Main artifact: `hello.rsh`.

Planned check, from the variant folder:

```text
Android RenderScript compiler: compile main.rs and invoke hello on local test device
```

Expected result: rsDebug contains Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://developer.android.com/guide/topics/renderscript/reference/rs_debug](https://developer.android.com/guide/topics/renderscript/reference/rs_debug)
