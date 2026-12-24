# 0270 GraphQL: variant `.graphqls`

## Recorded verification

**Syntax and behavior verified** on November 4, 2026. Load variant query with corpus schema, and variant schema with an independent query; run GraphQL.js with World, Reader, null and the schema default. [Evidence](../../verification/native_20261104_270_variants_result.json).

Role: GraphQL SDL schema, distinct from the operation document; byte-identical copy of the original native schema.

Variant type: **alias**. Byte-identical copy of examples/#270 GraphQL/schema.graphql

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
GraphQL buildSchema(readFileSync("hello.graphqls")); query { greeting } with greeting resolver and result comparison.
```

Expected result: greeting=Hello, World!; Reader check and null input correct; PASS.

## Earlier status
Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://www.graphql-js.org/docs/](https://www.graphql-js.org/docs/)
- [https://github.com/graphql/graphql-js](https://github.com/graphql/graphql-js)
- [https://spec.graphql.org/](https://spec.graphql.org/)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
