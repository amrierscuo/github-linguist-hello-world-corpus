# #097 CSON

Decode the CSON file into an object that contains only greeting=Hello, World!.

## Toolchain

Node.js v22.20.0; cson-parser 4.0.9

## Commands and procedure

From this folder:

```sh
npm install
node check.cjs
```

package.json pins the version of the parser; check.cjs compares the whole
returned object, including the absence of additional fields.

## Expected result

Parser returns exactly {greeting: "Hello, World!"}; exit 0 and greeting on stdout.

## Status

syntax and behavior verified.

CSON uses the CoffeeScript data representation. The checker calls cson-parser and compares the real object; it does not use regex to read the values.

Actual verification of 2026-10-08T11:33:44.249893+00:00 on Windows x64: [log](verification/result.json).
The log includes the SHA-256 hashes of the source and the checkers, versions, commands, exit codes, stdout, stderr and test limits.

## Primary sources

- [https://github.com/groupon/cson-parser](https://github.com/groupon/cson-parser)
- [https://github.com/bevry/cson](https://github.com/bevry/cson)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cson` | [hello.cson](hello.cson) verified |
