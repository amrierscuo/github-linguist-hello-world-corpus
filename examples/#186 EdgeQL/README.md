# #186 EdgeQL

## Verified on November 18, 2026

The official server evaluated the original EdgeQL statement and returned an exact singleton greeting.

Run `gel query --file hello.edgeql against isolated local Gel/EdgeDB`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Evaluate an EdgeQL query that returns a singleton of type str containing Hello, World!.

Canonical type `programming`, language_id `925235833`.

Expected toolchain: Gel/EdgeDB server and compatible CLI client.

From the example directory:

```sh
gel query --file hello.edgeql
```

Expected result: insieme singleton {'Hello, World!'}.

The query is read-only and does not require an application schema. A local Gel server is however necessary for actual verification.

Initial state: created; syntax and behavioral verification pending. Native toolchain not yet run: syntax and behavior verifications remain pending.

Sources for the language/format and original implementations:

- [EdgeQL — SELECT](https://docs.geldata.com/reference/edgeql/select)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.edgeql` | [hello.edgeql](hello.edgeql) Syntax and behavior verified |
| `.esdl` | [hello.esdl](variants/ext-esdl-2e6573646c/hello.esdl) created; verification pending |

</details>
