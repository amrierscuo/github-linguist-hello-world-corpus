# 0172 Dylan: variant `.intr`

Role: Melange Dylan interface that imports a function from a C header. Original textual form based on the Basic Use section of the Melange documentation; the C companion implements the greeting.

Type: **adapted**. Starting model: examples/#172 Dylan/hello.dylan; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
melange hello.intr <output>/hello.dylan; cc -c greeting.c -o <output>/greeting.o; compile the generated bindings and link the object in the compatible Dylan/Mindy project; invoke the binding of the hello_world function.
```

Expected result: Melange generates the bindings for hello_world; the linked Dylan consumer invokes the C function and prints Hello, World!.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://opendylan.org/getting-started-cli/hello-world.html](https://opendylan.org/getting-started-cli/hello-world.html)
- [https://opendylan.org/library-reference/io/format-out.html](https://opendylan.org/library-reference/io/format-out.html)
- [https://opendylan.org/download/index.html](https://opendylan.org/download/index.html)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://www.cs.cmu.edu/~gwydion/dylan-release/docs/omaker-out/melange.htm](https://www.cs.cmu.edu/~gwydion/dylan-release/docs/omaker-out/melange.htm)
- [https://package.opendylan.org/melange/introduction.html](https://package.opendylan.org/melange/introduction.html)
