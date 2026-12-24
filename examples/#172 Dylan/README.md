# #172 Dylan

## Verified on November 18, 2026

The native Dylan compiler compiled and linked the program. The resulting executable printed the exact greeting.

Run `dylan-compiler -build hello.lid; ./_build/bin/hello`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile an executable Dylan library and write Hello, World! with format-out.

## Toolchain

Open Dylan with common-dylan/io libraries; actual version to be recorded

## Commands and procedure

dylan-compiler -build hello.lid; _build/bin/hello

## Expected result

Compilation and linking exit 0; the executable prints the greeting plus newline.

## Status

Syntax and behavior verification pending.

library.dylan declares library and module, hello.lid lists the declarations first and then the program. The program uses the console format of the format-out module. The Dylan toolchain has not been replaced with a generic parser.

Remaining requirements:
- Open Dylan toolchain and libraries not set up; compilation/linking/execution pending.

## Primary sources and format reference

- [https://opendylan.org/getting-started-cli/hello-world.html](https://opendylan.org/getting-started-cli/hello-world.html)
- [https://opendylan.org/library-reference/io/format-out.html](https://opendylan.org/library-reference/io/format-out.html)
- [https://opendylan.org/download/index.html](https://opendylan.org/download/index.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.dylan` | [hello.dylan](hello.dylan), [library.dylan](library.dylan) Syntax and behavior verified |
| `.dyl` | [hello.dyl](variants/ext-dyl-2e64796c/hello.dyl) created; verification pending |
| `.intr` | [hello.intr](variants/ext-intr-2e696e7472/hello.intr) created; verification pending |
| `.lid` | [hello.lid](hello.lid) Syntax and behavior verified |

</details>
