# #402 Luau

Check the Luau types and print Hello, World! from a string variable.

Canonical type `programming`, language_id `365050359`.

Suggested toolchain: Luau CLI and official luau-analyze.

From the example directory:

```sh
luau-analyze hello.luau
luau hello.luau
```

Expected result: analysis without errors; stdout Hello, World! and LF.

Luau is verified with its own analyzer/runtime, separately from Lua; it does not use the Roblox API.

Recorded status: syntax verified; behavior verified. Toolchain: Luau official release 0.741 Windows x64. [Log](verification/result.json).

Sources:

- [Luau — syntax](https://luau.org/syntax)
- [Luau — official releases](https://github.com/luau-lang/luau/releases)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.luau` | [hello.luau](hello.luau) verified |
