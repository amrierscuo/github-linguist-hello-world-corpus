# 0472: Nim: `.nimrod`

Role: Historical Nimrod source name, same echo/let syntactic subset as the Nim program; a contemporary loader may require .nim.

Origin: Byte-identical copy of the original corpus source: examples/#472 Nim/hello.nim.

Required toolchain: Nim1.6.14 Ubuntu, backend C/GCC. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Copy the source to build/hello.nim; nim c -r build/hello.nim
```

Expected result: Hello, World! followed by a newline; exit0.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.nimrod`: `46f0e4621c8b9d1c31674c7086f534c6a673f52a940dfbea1c9bc168f14a494f`

Primary sources:

- https://nim-lang.org/docs/tut1.html
