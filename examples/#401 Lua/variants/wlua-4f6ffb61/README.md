# 0401: Lua: `.wlua`

Role: Windowed Lua source for Windows hosts; same Lua syntax, stdout might not have a console.

Origin: Byte-identical copy of the original corpus source: examples/#401 Lua/hello.lua.

Required toolchain: Lua 5.4.8 native Linux build from original sources. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Use the toolchain from the main README on the file hello.wlua; any generated files and renames required by the compiler go in a working directory.
```

Expected result: The program requires a host with stdout or a captured console to observe Hello, World!.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.wlua`: `07219cd9561b41ce1f39209958076c471b17855679c968b42767b0122423c782`

Primary sources:

- https://www.lua.org/manual/5.4/
