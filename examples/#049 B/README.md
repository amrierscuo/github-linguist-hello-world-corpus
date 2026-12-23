# #049 B

## Verified on November 18, 2026

The published native B compiler accepted the unchanged source, and the generated executable printed the exact greeting.

Run `bcause -o greeting hello.b; ./greeting`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `B`, type `programming`, `language_id: 700792152`.

Enter the ASCII characters of Hello, World! one at a time via the putchar library of the historical language B.

## Toolchain and reproduction

b, unavailable / not verified. Test environment: **Windows x64**.

It requires a toolchain of Ken Thompson's historic B and his putchar library. No toolchain B has been found; it is not compiled as C.

Comando/procedura from the example directory:

```text
Compilatore storico B: compilare hello.b con la libreria che espone putchar; eseguire il programma risultante (comando specifico da registrare quando disponibile).
```

Expected result: successful B compilation; stdout Hello, World! followed by newline.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

extrn declares the external function. Newline uses the B*n convention. The program avoids assumptions on the packed layout of B strings; calls work with individual characters.

Remaining requirements:

- b toolchain not installed or not available in this isolated verification environment.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain and SHA-256 of artifacts. `path_normalization` describes the replacements of artifacts.
machine paths; source bytes remain those identified by checksums.
If the log only records the availability of the tools, no parsing or runtime is attested.
Tools, dependencies and verification products remain in the work directory.

## Primary sources

- [https://www.bell-labs.com/usr/dmr/www/btut.pdf](https://www.bell-labs.com/usr/dmr/www/btut.pdf)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.b` | [hello.b](hello.b) Syntax and behavior verified |

</details>
