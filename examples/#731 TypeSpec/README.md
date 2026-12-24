# #731 TypeSpec

Compile a TypeSpec model with a string literal of the greeting.

## Toolchain

Microsoft TypeSpec 1.17.0; Node.js22.20.0

## Procedure

npm install @typespec/compiler; node verify.cjs

## Expected result

Hello, World!

## Status

syntax and behavior verified.

compile/NodeHost of the original compiler is used and the actual type of the property is read; the model describes a constraint of the contract.

Real check 2026-10-08T13:30:14.870000+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://typespec.io/docs/language-basics/models/](https://typespec.io/docs/language-basics/models/)
- [https://typespec.io/docs/language-basics/type-literals/](https://typespec.io/docs/language-basics/type-literals/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.tsp` | [hello.tsp](hello.tsp) verified |
