# 0083 C: variant `.h.in`

## Latest recorded verification

**Syntax and behavior verified** for `.h.in`. CMake configured the original C header template where required; GCC compiled each recorded C consumer and each resulting executable printed exactly Hello, World! plus LF. All files attached to this extension pair were exercised. [Recorded evidence](../../verification/native_20261105_batch_2e682e696e.json).

Role: CMake configured the original C header template where required;

Type: **adapted**. Starting model: examples/#083 C/hello.c; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
cmake -DOUT=<output> -P configure.cmake; gcc -std=c11 -I<output> consumer.c -o <output>/hello; <output>/hello
```

Expected result: Hello, World!

## Earlier status and evidence
Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://gcc.gnu.org/onlinedocs/gcc/Standards.html](https://gcc.gnu.org/onlinedocs/gcc/Standards.html)
- [https://www.gnu.org/software/libc/manual/html_node/Simple-Output.html](https://www.gnu.org/software/libc/manual/html_node/Simple-Output.html)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://cmake.org/cmake/help/latest/command/configure_file.html](https://cmake.org/cmake/help/latest/command/configure_file.html)
