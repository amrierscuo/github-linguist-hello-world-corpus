# #253 Glyph

Load PWI_Glyph 2 in Pointwise and write Hello, World! in the Messages window.

## Toolchain

Cadence Fidelity Pointwise with PWI_Glyph 2; the runtime version and license will be recorded when it is run.

## Commands and procedure

Open hello.glf with Script > Execute in Pointwise, or run it with the tclsh supplied with Pointwise.

## Expected result

The PWI_Glyph package loads; `puts` writes the greeting and a newline.

## Status

Syntax and behavioral verification pending.

Glyph is the Tcl interface of the Pointwise mesher, as documented by the vendor. `package require PWI_Glyph 2` keeps a generic `tclsh` from being mistaken for the Glyph runtime. No server was contacted and no license was used.

Remaining requirements:
- A working Cadence Fidelity Pointwise with PWI_Glyph 2. An academic Cadence OnCloud subscription is active, but no application starts from it ([screenshots and details](../../docs/evidence/glyph-pointwise/README.md)).

## Primary sources

- [https://pointwise.github.io/](https://pointwise.github.io/)
- [https://www.cadence.com/doc/user-manual/getting-started/command-line-options.html](https://www.cadence.com/doc/user-manual/getting-started/command-line-options.html)
- [https://github.com/pointwise/GlyphClientPython](https://github.com/pointwise/GlyphClientPython)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.glf` | [hello.glf](hello.glf) created; verification pending |
