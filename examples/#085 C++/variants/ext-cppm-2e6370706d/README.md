# 0085 C++: variant `.cppm`

## Latest recorded verification

**Syntax and behavior verified** for `.cppm`. The genuine native C++ toolchain compiled the exact module, importing consumer, ordinary consumer or re2c-generated scanner as recorded. Every resulting console executable printed exactly Hello, World! plus LF. Module interfaces were compiled with GCC C++20 Modules TS, without text rewriting. [Recorded evidence](../../verification/native_20261105_batch_2e6370706d.json).

Role: exported C++20 module interface, imported by the consumer.

Type: **adapted**. Starting model: examples/#085 C++/hello.cpp; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
Clang with C++20 modules: clang++ -std=c++20 -x c++-module --precompile hello.cppm -o <output>/greeting.pcm; clang++ -std=c++20 consumer.cpp <output>/greeting.pcm -fprebuilt-module-path=<output> -o <output>/hello; <output>/hello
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
- [https://www.open-std.org/jtc1/sc22/wg21/](https://www.open-std.org/jtc1/sc22/wg21/)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://clang.llvm.org/docs/StandardCPlusPlusModules.html](https://clang.llvm.org/docs/StandardCPlusPlusModules.html)
