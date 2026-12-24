# #340 JetBrains MPS

## Verified on November 19, 2026

The original project descriptors loaded the MPS language, solution and models. The publisher headless generator emitted Java for the source solution. Compiling and running that Java printed the exact greeting.

Run `ant -noinput generate; javac -d classes <generated .java>; java -cp classes <generated main>`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

The `project/` project comes from the official JetBrains **The Simplest Language** sample, distributed under Apache-2.0. It stores `.mps` models, `.mpl` language definition and `.msd` solution descriptor, with the real concept registries and original references.

The text property of the sandbox node was changed to `Hello, World!`. Folders and descriptor names were shortened, updating the project paths and keeping model roots, namespaces, IDs and registries, to avoid excessively long paths on Windows. The official generator uses BaseLanguage to generate a Java class with `main` that prints that property. The generated Java sources and the caches are not included: they must be regenerated from the IDE.

## Reproduction

Open `project/` in a compatible version of MPS, load language and solution, check the models, rebuild all modules and run the sandbox class `Hello`. Expected result: `Hello, World!` on stdout.

Artifact created from an adapted official project. **MPS syntax and semantics not verified**: no opening, concept resolution or native generation performed. XML parsing does not replace these checks.

## Provenance and license

https://github.com/JetBrains/MPS/tree/master/samples/_theSimplestLanguage

Copyright JetBrains and contributors. Full license: `LICENSE-JetBrains-MPS-Apache-2.0.txt`. `source_provenance.json` records adaptation and fingerprints; XML files of the official project retain their structures, without invented AST.

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mps` | [main@generator.mps](project/languages/l/generator/template/main%40generator.mps), [behavior.mps](project/languages/l/languageModels/behavior.mps), [editor.mps](project/languages/l/languageModels/editor.mps), [structure.mps](project/languages/l/languageModels/structure.mps), [typesystem.mps](project/languages/l/languageModels/typesystem.mps), [sandbox.mps](project/solutions/s/jetbrains/mps/samples/theSimplestLanguage/sandbox/sandbox.mps) Syntax and behavior verified |
| `.mpl` | [Language.mpl](project/languages/l/Language.mpl) Syntax and behavior verified |
| `.msd` | [Solution.msd](project/solutions/s/Solution.msd) Syntax and behavior verified |

</details>
