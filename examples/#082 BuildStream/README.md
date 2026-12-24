# #082 BuildStream

## Verified on November 18, 2026

The official BuildStream project built the unchanged import element. Its artifact checkout materialized a file with the exact expected greeting and newline.

Run `bst --no-interactive build hello.bst; bst --no-interactive artifact checkout --directory artifact hello.bst`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Import hello.txt into a BuildStream artifact and read Hello, World! from the exported artifact.

## Toolchain

BuildStream 2.x, project with min-version 2.0; toolchain not run and exact version to be recorded.

## Commands and procedure

From the example folder, which contains project.conf:

```sh
bst --version
bst show hello.bst
bst build hello.bst
bst artifact checkout --directory build-artifact hello.bst
cat build-artifact/hello.txt
```

BuildStream manages its source and artifact cache.
The hello.txt file comes from the project; checkout makes the result verifiable.
Record the toolchain and build log before crediting verification.

## Expected result

Build and checkout of the import element without errors; hello.txt in the artifact contains exactly Hello, World! plus newline.

## Status

Syntax and behavior verification pending.

project.conf provides the project context; elements/hello.bst uses the local source and the import plugin. A YAML parser does not test a BuildStream build.

Remaining requirements:
- BuildStream and the cache/sandbox backend are not available: project parsing and build/checkout not executed.

## Primary sources

- [https://docs.buildstream.build/master/tutorial/first-project.html](https://docs.buildstream.build/master/tutorial/first-project.html)
- [https://docs.buildstream.build/2.3/format_project.html](https://docs.buildstream.build/2.3/format_project.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bst` | [hello.bst](elements/hello.bst) Syntax and behavior verified |

</details>
