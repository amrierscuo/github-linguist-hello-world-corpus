# #408 MAXScript

## Verified on December 12, 2026

3ds Max 2027 was started with -U MAXScript on a wrapper that opened a Listener log (openLog outputOnly:true), ran fileIn on the exact hello.ms, closed the log and quit. The log held exactly Hello, World! followed by CR LF, and 3ds Max exited with code 0. The same wrapper evaluated the exact hello.mcr and then ran the CorpusGreeting macro with macros.run, which also wrote exactly Hello, World! and CR LF. A control script with an unterminated string raised a MAXScript syntax error.

Run: In the MAXScript Listener of 3ds Max: fileIn "hello.ms". For the macro: In 3ds Max: fileIn "hello.mcr", then macros.run "Corpus Examples" "CorpusGreeting".

[Checks, toolchain and SHA-256](verification/native_20261212_3dsmax_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Write the greeting in the MAXScript Listener.

Canonical type `programming`, language_id `217`.

Suggested toolchain: Autodesk 3ds Max MAXScript runtime.

From the example directory:

```sh
Run fileIn "hello.ms" in the MAXScript Listener of a test scene.
```

Expected result: The Listener shows exactly Hello, World! and a newline.

No operation on the scene; verification requires the MAXScript owner runtime.

Initial state: created; syntax and behavioral verification pending. Runtime Autodesk 3ds Max unavailable.

Sources:

- [Autodesk — MAXScript format](https://help.autodesk.com/view/MAXDEV/2026/ENU/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ms` | [hello.ms](hello.ms) Syntax and behavior verified
| `.mcr` | [hello.mcr](variants/mcr-27698a41/hello.mcr) Syntax and behavior verified

</details>
