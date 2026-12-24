# #059 Beef

## Verified on November 19, 2026

The official CLI built the original Beef source in a minimal console workspace. The native executable printed the exact greeting.

Run `BeefBuild -workspace=<isolated project> -config=Release -platform=Win64 && run the generated console program`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave800_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Beef`, type `programming`, `language_id: 545626333`.

Compile a Beef console application and print Hello, World! from Program.Main.

## Toolchain and reproduction

BeefBuild.exe, unavailable / not verified. Test environment: **Windows x64**.

The workspace files must be generated with BeefBuild -new in the work copy; the corpus contains the original source module.

Command/procedure from the example directory:

```text
In a working copy: BeefBuild -new; replace src/Program.bf with the provided source; BeefBuild -run
```

Expected result: Workspace compiled without errors; console Hello, World! followed by a newline.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Use the static Main function and Console.WriteLine of the Beef library. BeefBuild is not present: no compilation or execution is attested.

Remaining requirements:

- BeefBuild.exe toolchain not installed or not available in this isolated verification environment.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain and SHA-256 of artifacts. `path_normalization` describes the replacements of artifacts.
machine paths; source bytes remain those identified by checksums.
If the log only records the availability of the tools, no parsing or runtime is attested.
Tools, dependencies and verification products remain in the work directory.

## Primary sources

- [https://www.beeflang.org/docs/getting-start/](https://www.beeflang.org/docs/getting-start/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.bf` | [Program.bf](src/Program.bf) Syntax and behavior verified |

</details>
