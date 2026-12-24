# #403 M

## Latest recorded verification

**Syntax and behavior verified** on November 5, 2026.

Native FIS-GT.M compiled and ran the exact M bytes after the documented HELLO.m filename staging. No database access or server was used.

[Native commands, versions, outputs and SHA-256](verification/native_20261105_batch_main.json).

## Extension results

- `.mumps`: syntax and behavior verified.

<details>
<summary>Original instructions and earlier status</summary>

Run an M/MUMPS routine that writes the greeting.

Canonical type `programming`, language_id `214`.

Suggested toolchain: YottaDB or GT.M with M routines enabled.

From the example directory:

```sh
yottadb -run HELLO
```

Expected result: stdout Hello, World! and LF.

In M the initial space distinguishes the commands from the labels. For the runtime, install the routine as HELLO.m in a dedicated routine directory; the .mumps remains the canonical artifact.

Initial state: created; syntax and semantics pending. YottaDB/GT.M runtime not yet available.

Sources:

- [YottaDB — programming in M](https://docs.yottadb.com/ProgrammersGuide/langfeat.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mumps` | [hello.mumps](hello.mumps) syntax and behavior verified |
| `.m` | [hello.m](variants/m-f7140aa0/hello.m) created; verification pending |

</details>
