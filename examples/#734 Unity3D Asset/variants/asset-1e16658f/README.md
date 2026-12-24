# 0734: Unity3D Asset: `.asset`

Textual Unity TextAsset written to contain the greeting; native import still pending.

Origin: original example written for the role of this suffix.

Main artifact: `hello.asset`.

Planned check, from the variant folder:

```text
Unity Editor isolated project: import hello.asset; inspect TextAsset.text
```

Expected result: TextAsset.text == Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://docs.unity3d.com/Manual/FormatDescription.html](https://docs.unity3d.com/Manual/FormatDescription.html)
- [https://docs.unity3d.com/ScriptReference/TextAsset.html](https://docs.unity3d.com/ScriptReference/TextAsset.html)
