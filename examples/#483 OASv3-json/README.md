# #483 OASv3-json

Validate the OpenAPI contract and the response of a local HTTP consumer.

## Toolchain

Node.js v22.20.0; {'@apidevtools/swagger-parser': '13.1.0', 'ajv': '8.20.0'}

## Procedure

npm install; node verify.cjs hello.json

## Expected result

Hello, World!

## Status

syntax and behavior verified.

The original parser validates and dereferences the document; Ajv validates the schema and rejects a different greeting. The HTTP loopback consumes the contract example. example.invalid is only metadata; no external service is contacted.

Real check 2026-10-08T13:10:39.706810+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://spec.openapis.org/oas/v3.0.3.html](https://spec.openapis.org/oas/v3.0.3.html)
- [https://apidevtools.com/swagger-parser/](https://apidevtools.com/swagger-parser/)
- [https://ajv.js.org/](https://ajv.js.org/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.json` | [hello.json](hello.json), [package.json](package.json) verified |
