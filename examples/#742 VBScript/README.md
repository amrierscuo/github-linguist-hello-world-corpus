# #742 VBScript

Run VBScript with the Windows console script host.

Canonical type `programming`, language_id `408016005`.

Suggested toolchain: Windows cscript.exe and VBScript engine.

From the example directory:

```sh
cscript //nologo hello.vbs
```

Expected result: stdout Hello, World! and a newline.

cscript is used in console mode, without dialogues.

Recorded status: syntax verified; behavior verified. Toolchain: Windows cscript console host + original VBScript engine. [Log](verification/result.json).

Opened with `wscript.exe` on Windows 11, the unchanged file shows its greeting in a message box: [evidence](verification/native_20261224_wscript_box.json), [screenshot](verification/native_20261224_wscript_box.png). The screenshot shows the complete message box of Microsoft Windows Script Host. Used with permission from Microsoft. It contains Microsoft copyrighted content, is excluded from the project's MIT License, and no further rights to it are granted.

Sources:

- [Windows Script Host](https://learn.microsoft.com/en-us/previous-versions/windows/desktop/legacy/9bbdkx3k(v=vs.85))

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.vbs` | [hello.vbs](hello.vbs) verified |
