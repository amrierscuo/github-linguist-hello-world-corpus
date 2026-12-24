# #129 CodeQL

## Verified on November 18, 2026

The CodeQL engine executed the original constant-only table query against a synthetic one-file database. The decoded result contained exactly one row and the expected greeting.

Run `codeql database create <scratch>; codeql query run --database <scratch> --output hello.bqrs hello.ql; codeql bqrs decode --format=csv hello.bqrs`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `CodeQL`, type `programming`, `language_id: 424259634`.

Return a single CodeQL row with column greeting equal to Hello, World! by string concatenation.

## Toolchain and reproduction

Required native toolchain unavailable or not configured, unavailable version / not verified. Test environment: **Windows x64**.

It requires the authentic CodeQL CLI. qlpack.yml defines a local query pack without dependencies; the constant query does not require a specific analysis schema or the libraries of a language. The evaluation command is to be checked with the available CLI; if it requires a database, use a compatible local test.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
codeql query compile hello.ql; codeql query run hello.ql --output hello.bqrs; codeql bqrs decode --format=csv hello.bqrs
```

Expected result: Query compiled; table with one column greeting and one row Hello, World!.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Greeting is a value of a QL select, not a comment. The CLI has not been found and no results have been compiled or decoded. No remote repository, token or account is required for local preparation of this example.

Remaining requirements:

- CodeQL native CLI is unavailable; query compile/evaluation remains pending and requires no external repository/account.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://codeql.github.com/docs/ql-language-reference/queries/](https://codeql.github.com/docs/ql-language-reference/queries/)
- [https://docs.github.com/en/code-security/reference/code-scanning/codeql/codeql-cli-manual/query-compile](https://docs.github.com/en/code-security/reference/code-scanning/codeql/codeql-cli-manual/query-compile)
- [https://docs.github.com/en/code-security/reference/code-scanning/codeql/codeql-cli-manual/query-run](https://docs.github.com/en/code-security/reference/code-scanning/codeql/codeql-cli-manual/query-run)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.ql` | [hello.ql](hello.ql), [consumer.ql](variants/ext-qll-2e716c6c/consumer.ql) created; verification pending |
| `.qll` | [hello.qll](variants/ext-qll-2e716c6c/hello.qll) created; verification pending |

</details>
