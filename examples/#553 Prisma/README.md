# #553 Prisma

Original canonical entry and order from reference/languages.yml.

Validate Prisma Schema Language with a Greeting model and default Hello, World!.

## Toolchain and reproduction

Prisma 7.10.0; Node.js 22.20.0; Python 3.13.9; SQLite 3.51.0. Test performed on Windows x64.

From the example folder, install isolated dependencies and check:

```text
npm --prefix .tools install --save-exact prisma@7.10.0
python verify.py .tools
```

## Status and evidence

Artifact created; syntax verified; behavior verified.

Prisma validates the original schema and generates the SQL migration with migrate diff. SQLite runs the SQL and inserts a row omitting text: the value read must be Hello, World!. Config and database are temporary local ones. No Prisma Client test is claimed.

Expected result: Hello, World!.

Real log: [verification/toolchain.json](verification/toolchain.json) with commands, versions, exit code, stdout/stderr and SHA-256. No access to cloud services or remote databases.

## Primary sources

- [https://docs.prisma.io/docs/cli/v7/migrate/diff](https://docs.prisma.io/docs/cli/v7/migrate/diff)
- [https://www.prisma.io/docs/orm/prisma-schema/data-model/models](https://www.prisma.io/docs/orm/prisma-schema/data-model/models)

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.prisma` | [hello.prisma](hello.prisma) syntax and behavior verified |
