# #311 Imba

Compile and run Imba to write the greeting to the Node console.

## Toolchain

Imba 2.0.0-alpha.253; Node.js 22.20.0

## Commands and procedure

npm install; npx imba hello.imba

## Expected result

CLI exit 0; console.log emitting Hello, World! plus newline.

## Status

syntax and behavior verified.

The original CLI compiles the .imba file and actually executes it. package.json pins the tested version; bundle/cache stay in work. No browser is required.

Actual verification of 2026-10-08T12:30:00.143794+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://github.com/imba/imba](https://github.com/imba/imba)
- [https://imba.io/](https://imba.io/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.imba` | [hello.imba](hello.imba) verified |
