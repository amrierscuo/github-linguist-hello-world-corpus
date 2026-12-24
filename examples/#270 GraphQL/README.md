# #270 GraphQL

Canonical entry `GraphQL`, type `data`, language_id `139`.

Parse a GraphQL schema/query, check the types and execute a parameterized query with a local resolver.

## Toolchain and reproduction

Official GraphQL.js reference implementation, 16.11.0; Node.js 22.20.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Official GraphQL.js 16.11.0 and Node.js 22.20.0. No server/account is necessary; schema.graphql and hello.graphql files are original.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
npm install --prefix .tools graphql@16.11.0; node verify.cjs .tools
```

Expected result: greeting=Hello, World!; Reader check and null input correct; PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The test validates the AST against the schema, runs World and Reader and checks the error for name=null. The local resolver calculates the string through the authentic GraphQL execution engine.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.graphql-js.org/docs/](https://www.graphql-js.org/docs/)
- [https://github.com/graphql/graphql-js](https://github.com/graphql/graphql-js)
- [https://spec.graphql.org/](https://spec.graphql.org/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.graphql` | [hello.graphql](hello.graphql), [schema.graphql](schema.graphql) verified |
| `.gql` | [hello.gql](variants/ext-gql-2e67716c/hello.gql) syntax and behavior verified |
| `.graphqls` | [hello.graphqls](variants/ext-graphqls-2e6772617068716c73/hello.graphqls) syntax and behavior verified |

## Additional extension verification

- `.gql`: verified on November 4, 2026. [Evidence](verification/native_20261104_270_variants_result.json).
- `.graphqls`: verified on November 4, 2026. [Evidence](verification/native_20261104_270_variants_result.json).
