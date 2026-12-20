# #560 Propeller Spin

## Verified on December 20, 2026 with Parallax's chip design

OpenSpin compiled the unchanged sample. Parallax's own Verilog design of the Propeller 1 chip, with its original ROMs, booted the program in simulation: `main` returned and the cog stopped. Called from a small test object, `main` returned the string `Hello, World!`. No physical chip was used. [Evidence](verification/native_20261220_propeller1.json) and [public run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50629059881).

## Earlier run on November 18, 2026 (spin2cpp and GNU C, unofficial, superseded)

The official Spin translator compiled the unchanged source. Host execution of that emitted code dereferenced the returned address and read the exact thirteen-byte data block and NUL terminator.

Run `spin2cpp --ccode hello.spin; gcc -fno-pie -no-pie ...; ./check`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/toolchain.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Fill Propeller Spin and make available the DAT Hello, World! string to main.

DAT definisce13byte ASCII e il terminatore NUL; PUB main restituisce il puntatore alla stringa. Il compiler autentico genera un binario44byte. L’esecuzione del target e la lettura del dato non vengono attribuite alla sola compilazione.

## Toolchain and reproduction

OpenSpin1.00.81 originale Parallax; costruito con GCC/G++

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
openspin -b -o hello.binary hello.spin
```

```text
Caricare/eseguire hello.binary su un runtime Propeller appropriato.
```

## Expected result and status

Accepted compilation; main returns the address of Hello, World! NUL.

Artifact created: yes. Syntax verified: yes. Behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://github.com/parallaxinc/OpenSpin

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.spin` | [hello.spin](hello.spin) syntax and behavior verified |

</details>
