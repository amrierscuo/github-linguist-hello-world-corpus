# 0138 Cpp-ObjDump: variant `.cpp-objdump`

Role: Authentic textual objdump disassembly of the already present C++ program: only an alias of the format, not compilable C++ code.

Variant type: **alias**. Byte-identical copy of examples/#138 Cpp-ObjDump/hello.cppobjdump

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
Regenerate the disassembly with objdump -d -C on the original C++ binary in an external output and compare with hello.cpp-objdump.
```

Expected result: x86_64 ELF dump with <main>: and .rodata section; strings finds Hello, World!; the executable exits 0 with the greeting.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://sourceware.org/binutils/docs/binutils/objdump.html](https://sourceware.org/binutils/docs/binutils/objdump.html)
- [https://sourceware.org/binutils/docs/binutils/strings.html](https://sourceware.org/binutils/docs/binutils/strings.html)
- [https://gcc.gnu.org/onlinedocs/gcc/Invoking-G_002b_002b.html](https://gcc.gnu.org/onlinedocs/gcc/Invoking-G_002b_002b.html)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
