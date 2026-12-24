# #668 SmPL

The original semantic patch `hello.cocci` replaces `puts("Goodbye")` with
`puts("Hello, World!")` in the original C fixture `input.c`.

## Toolchain and reproduction

Coccinelle spatch 1.1.1, Ubuntu amd64 package 1.1.1.deb-5build1, compiled
with OCaml 4.14.1; GCC 13.3.0. Ubuntu 24.04 via WSL2.
The original Coccinelle package is extracted only in a work directory;
no global installations or additional dependencies are required for this patch.

From the example directory, with available spatch and an external output:

```sh
mkdir -p <output>/build
spatch --version
spatch --sp-file hello.cocci input.c -o <output>/build/hello.c
gcc -std=c11 -Wall -Wextra -pedantic <output>/build/hello.c -o <output>/build/hello
<output>/build/hello
```

For the extracted package, use the `<prefisso>/usr/bin/spatch` path and set
`COCCINELLE_HOME=<prefisso>/usr/lib/coccinelle`, as in the real log.
Result: patch applied, successful compilation and `Hello, World!` followed by LF,
exit code 0. The generated source contains the replacement and no longer contains
the previous call.

## Status and evidence

syntax **verified** by the original SmPL parser; behavior **verified** by means of
real transformation, GCC compilation and execution of the result.
The test only concerns the original fixtures, without patching project sources.
The bytes of `hello.cocci` and `input.c` remain unchanged.

[Native log](verification/native.json): versions, commands, exit code, stdout/stderr,
SHA-256 hash of original artifacts, package tool, C generated and
executed binary. The `path_normalization` note describes the path replacements.
Sources and generated files remain in the external work directory.

## Primary sources

- [Coccinelle, original project](https://coccinelle.gitlabpages.inria.fr/website/)
- [Original repository and documentation](https://github.com/coccinelle/coccinelle)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cocci` | [hello.cocci](hello.cocci) verified |
