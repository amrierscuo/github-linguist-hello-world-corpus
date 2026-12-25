# #546 Portugol

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with Portugol Studio 2.7.4.

## Official run on December 24, 2026

LITE, a laboratory of the University of Vale do Itajaí (UNIVALI), makes Portugol Studio. The console program of its release ran the unchanged file:

```text
$ java -jar aplicacao/portugol-console.jar hello.por -no-wait
Hello, World!
```

A copy with a misspelled function was refused: the function escrevaa is not declared (line 6). Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

## Reference run on November 18, 2026 (unofficial, not counted)

Portugol Studio JS, an independent version of the language in JavaScript, ran the program and printed the greeting. The tracker called it official by mistake.

The published Portugol Studio JS tokenizer and bytecode compiler processed the original input. Its standalone VM executed the original program and the text output contained the exact greeting.

Run `node check.cjs <upstream source directory> tokenizer.js parser.js vm.js vmcompiler.js`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Run a Portugol2.0 program and write Hello, World!.

The program uses funcao inicio, cadeia and escreva with distinct arguments. The form is Portugol Studio, distinct from VisuAlg/Pascal.

## Toolchain and reproduction

Original Portugol Studio/UNIVALI; version to be recorded

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
Open hello.por in Portugol Studio and run inicio.
```

## Expected result and status

Hello, World! followed by a newline; exit0.

Artifact created: yes. syntax verified: no. behavior verified: no.

Documented source; no original parser/compiler/runtime was run for this item.

Blockers: Portugol Studio compiler/runtime not set up.

## Primary sources

- https://github.com/UNIVALI-LITE/Portugol-Studio
- https://univali-lite.github.io/Portugol-Studio/

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.por` | [hello.por](hello.por) Syntax and behavior verified |

</details>
