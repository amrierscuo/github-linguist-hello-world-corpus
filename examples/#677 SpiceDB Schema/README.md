# #677 SpiceDB Schema

## Verified on November 18, 2026

The genuine SpiceDB instance loaded the unchanged schema. It granted the synthetic view permission for the exact greeting and denied the same relationship with a different message.

Run `zed schema write hello.zed; create the caveated fixture relationship; zed permission check with actual and control strings`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Validate a SpiceDB scheme and a caveat that allows reading message is greeting.

Canonical type `data`, language_id `864005057`.

Suggested toolchain: SpiceDB and zed in isolated environment.

From the example directory:

```sh
zed validate hello.zed; evaluate the greeting caveat in an isolated SpiceDB backend with message="Hello, World!".
```

Expected result: accepted scheme; caveat greeting true only for Hello, World!.

The example does not change a permission database. The exact command depends on the zed version.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet performed: syntax and behavior remain pending.

Sources:

- [SpiceDB schema](https://authzed.com/docs/spicedb/concepts/schema)
- [SpiceDB caveats](https://authzed.com/docs/spicedb/concepts/caveats)

zed validated also accepts raw .zed files; the control of the caveat in a backend remains a distinct requirement. [Original CLI](https://github.com/authzed/zed/blob/main/internal/cmd/validate.go).

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.zed` | [hello.zed](hello.zed) Syntax and behavior verified |

</details>
