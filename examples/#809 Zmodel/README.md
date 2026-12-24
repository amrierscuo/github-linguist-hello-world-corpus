# #809 Zmodel

Original canonical entry and order from reference/languages.yml.

Parse a Zmodel schema with a default greeting.

## Toolchain and reproduction

ZenStack 2.22.3; Prisma 6.19.0; Node.js 22.20.0; Python 3.13.9; SQLite 3.51.0. Test performed on Windows x64.

From the example folder, install isolated dependencies and check:

```text
npm --prefix .tools install --save-exact zenstack@2.22.3 @zenstackhq/runtime@2.22.3; npm --prefix .tools-prisma install --save-exact prisma@6.19.0
python verify.py .tools .tools-prisma
```

## Status and evidence

Artifact created; syntax verified; behavior verified.

The official ZenStack parser loads the original schema and its PrismaSchemaGenerator produces the Prisma schema. Prisma 6 validates and generates SQL; SQLite inserts a row without message and checks the default greeting. The allow policy is not exercised through an ORM client. Dependencies and results are isolated from the sample folder.

Expected result: Hello, World!

Real log: [verification/result.json](verification/result.json) with commands, versions, exit code, stdout/stderr and SHA-256. No access to cloud services or remote databases.

## Primary sources

- [https://github.com/zenstackhq/zenstack/tree/v2.22.3](https://github.com/zenstackhq/zenstack/tree/v2.22.3)
- [https://zenstack.dev/docs/reference/cli](https://zenstack.dev/docs/reference/cli)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.zmodel` | [hello.zmodel](hello.zmodel) syntax and behavior verified |
