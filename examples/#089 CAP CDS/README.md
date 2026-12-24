# #089 CAP CDS

Define in CAP CDS a Greeting entity with a message field of type String(13), default value Hello, World! and a greeting annotation equal to the greeting; compile CSN and SQL.

## Toolchain

Node.js v22.20.0; @sap/cds-compiler 7.1.1

## Commands and procedure

From this folder:

```sh
npm install
node check.cjs
```

The checker uses the SAP compiler's compileSync, reads the typed CSN
obtained and generates SQLite SQL with compiler.to.sql. It checks
type/length/default of the field and the annotation, then the default in SQL.

## Expected result

Exit 0; CSN resolves cds.String, length = 13, default.val = Hello, World!; SQLite SQL contains DEFAULT Hello, World!.

## Status

syntax and behavior verified.

The verified semantics cover the compiled model and SQL generation. No CAP deployment or database execution is claimed.

Actual verification of 2026-10-08T11:33:47.627864+00:00 on Windows x64: [log](verification/result.json).
The log includes the SHA-256 hashes of the source and the checkers, versions, commands, exit codes, stdout, stderr and test limits.

## Primary sources

- [https://cap.cloud.sap/docs/cds/cdl](https://cap.cloud.sap/docs/cds/cdl)
- [https://cap.cloud.sap/docs/cds/csn](https://cap.cloud.sap/docs/cds/csn)
- [https://cap.cloud.sap/docs/cds/compiler/messages](https://cap.cloud.sap/docs/cds/compiler/messages)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cds` | [hello.cds](hello.cds) verified |
