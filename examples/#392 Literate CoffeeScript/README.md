# #392 Literate CoffeeScript

Compile indented code in a Literate CoffeeScript document and print the greeting.

## Toolchain

coffeescript 2.7.0; Node 22.20.0

## Commands and procedure

npm install; npx coffee hello.litcoffee

## Expected result

Extra text ignored, indented code compiled; stdout Hello, World! plus newline.

## Status

syntax and behavior verified.

The .litcoffee format is recognized by the official compiler; execution on the Node runtime is real. The block is not extracted manually to count the verification.

Actual verification of 2026-10-08T12:48:17.110423+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://coffeescript.org/#literate](https://coffeescript.org/#literate)
- [https://github.com/jashkenas/coffeescript](https://github.com/jashkenas/coffeescript)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.litcoffee` | [hello.litcoffee](hello.litcoffee) verified |
| `.coffee.md` | [hello.coffee.md](variants/coffee-md-862b0193/hello.coffee.md) created; verification pending |
