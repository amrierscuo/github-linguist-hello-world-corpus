# #169 Dogescript

Compile Dogescript to JavaScript and print Hello, World! with console.loge.

## Toolchain

Node.js v22.20.0; dogescript 2.4.3

## Commands and procedure

npm install; node check.cjs

## Expected result

Compiler generates valid JavaScript; execution produces exactly one greeting.

## Status

syntax and behavior verified.

check.cjs calls the original Dogescript compiler, compiles the result with Node's vm.Script and runs its code while capturing console.log. The checker does not translate the language.

Actual verification of 2026-10-08T11:56:12.746770+00:00 on Windows x64: [log](verification/result.json).
Hashes of sources/checker, actual versions and commands, exit codes, stdout/stderr and test limits are in the log.

## Primary sources and format reference

- [https://github.com/dogescript/dogescript](https://github.com/dogescript/dogescript)
- [https://github.com/dogescript/dogescript/blob/master/LANGUAGE.md](https://github.com/dogescript/dogescript/blob/master/LANGUAGE.md)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.djs` | [hello.djs](hello.djs) verified |
