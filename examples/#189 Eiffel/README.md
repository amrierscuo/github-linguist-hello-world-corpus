# #189 Eiffel

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with ISE EiffelStudio 26.09.

## Official run on December 24, 2026

Eiffel Software, the company of the language's author, makes EiffelStudio. Its compiler built the unchanged class, and the program ran:

```text
$ ec -batch -clean -finalize -c_compile -config hello.ecf -target hello
$ ./hello
Hello, World!
```

A copy with an unclosed text was refused with a syntax error on line 9, and no program was built. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- EiffelStudio needs a project file. The [check script](../../tools/official/189.sh) writes it: it names the root class, its make feature and the base library.

## Reference run on November 18, 2026 (unofficial, not counted)

Gobo Eiffel 26.10.18, an independent compiler, built the class and its program printed the greeting.

Gobo Eiffel compiled and linked the original class. The resulting executable printed the exact greeting.

Run `gec --finalize --cc=gcc hello_world.e; run native executable`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Compile an Eiffel root class and print Hello, World! followed by a newline.

Canonical type `programming`, language_id `99`.

Toolchain provided: EiffelStudio with ec compiler and basic library.

From the example directory:

```sh
Compile hello_world.e as root class HELLO_WORLD, creation make; run the resulting program.
```

Expected result: stdout `Hello, World!` followed by a newline.

The system configuration is created in the IDE or with the single-file compilation function documented for the distribution.

Initial state: created; syntax and behavioral verification pending. Native toolchain not yet run: syntax and behavior verifications remain pending.

Sources for the language/format and original implementations:

- [Eiffel — Hello World and compilation](https://www.eiffel.org/article/hello_world)
- [Eiffel — language tutorial](https://www.eiffel.org/doc/eiffel/ET-_Hello_World)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.e` | [hello_world.e](hello_world.e) Syntax and behavior verified |

</details>
