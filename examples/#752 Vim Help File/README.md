# #752 Vim Help File

Generate helptags with Vim and resolve the hello-world tag in the documentation.

Canonical type `prose`, language_id `508563686`.

Suggested toolchain: Vim help engine.

From the example directory:

```sh
Copy hello.txt into a test doc directory; :helptags doc; :help hello-world
```

Expected result: help tag resolved; the help buffer contains the line Hello, World!.

The tag is read by the Vim help engine; it does not just search for the string with Python.

Recorded status: syntax verified; behavior verified. Toolchain: Vim9 native help tag resolver. [Log](verification/result.json).

Sources:

- [Vim help writing](https://vimhelp.org/helphelp.txt.html#help-writing)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.txt` | [hello.txt](hello.txt) verified |
