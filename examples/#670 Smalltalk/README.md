# #670 Smalltalk

## Verified on November 18, 2026

GNU Smalltalk evaluated the original Transcript message sequence in its genuine image and printed the greeting.

Run `gst -I <GNU image> -q hello.st`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Run Smalltalk and write the greeting to the Transcript.

Canonical type `programming`, language_id `352`.

Suggested toolchain: GNU Smalltalk.

From the example directory:

```sh
gst hello.st
```

Expected result: Transcript receives Hello, World! followed by a newline.

The chosen dialect is GNU Smalltalk and running it requires that runtime.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [GNU Smalltalk](https://www.gnu.org/software/smalltalk/manual/html_node/Hello-world.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.st` | [hello.st](hello.st) Syntax and behavior verified |
| `.cs` | [hello.cs](variants/cs-a9f0f152/hello.cs) created; verification pending |

</details>
