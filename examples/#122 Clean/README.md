# #122 Clean

Canonical entry `Clean`, type `programming`, `language_id: 60`.

Open the console stream through the unique Clean world, concatenate the greeting, write it and close the stream.

## Toolchain and reproduction

Clean 3.1 stable distribution, local clm, 3.1. Test environment: **Ubuntu 24.04 WSL2/Linux x86_64**.

Official Clean 3.1 Linux x86_64 distribution, installed with make in a working directory. If clm does not resolve the internal paths, set CLEANLIB=<clean>/lib/exe, CLEANPATH=<clean>/lib/StdEnv and CLEANILIB=<clean>/lib. Compile a copy of Hello.icl: clm creates its products next to the module.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
clm -nr -nt -nw Hello -o hello; ./hello
```

Expected result: Successful compilation; stdout exactly Hello, World! followed by LF.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Start passes the *World value to stdio and fclose, respecting the uniqueness discipline. -nr disables the runtime's automatic printing of the final world value; -nt disables timing.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://clean.cs.ru.nl/Download_Clean](https://clean.cs.ru.nl/Download_Clean)
- [https://clean.cs.ru.nl/*NIX_Instructions](https://clean.cs.ru.nl/*NIX_Instructions)
- [https://clean.cs.ru.nl/Clean_language_report](https://clean.cs.ru.nl/Clean_language_report)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.icl` | [Hello.icl](Hello.icl), [Consumer.icl](variants/ext-dcl-2e64636c/Consumer.icl), [Greeting.icl](variants/ext-dcl-2e64636c/Greeting.icl) created; verification pending |
| `.dcl` | [Greeting.dcl](variants/ext-dcl-2e64636c/Greeting.dcl) created; verification pending |
