# #560 Propeller Spin

## Verification status

Syntax: **verified** with the original OpenSpin compiler ([evidence](verification/toolchain.json)). Behavior: **pending**: a Parallax Propeller (P8X32A) chip, the official runtime, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The behavior check recorded below used spin2cpp 7.8.0 and GNU C, which is not the official runtime, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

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

Artifact created: yes. syntax verified: yes. behavior verified: no.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

Impedimenti: Runtime/emulatore Propeller non preparato; semantica pendente.

## Primary sources

- https://github.com/parallaxinc/OpenSpin

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.spin` | [hello.spin](hello.spin) syntax verified; behavior pending (unofficial reference run only) |

</details>
