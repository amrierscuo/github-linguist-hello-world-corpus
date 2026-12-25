# #135 Component Pascal

## Verified on December 18, 2026 with BlackBox Component Builder 1.7.2

BlackBox Component Builder 1.7.2 (BlackBox Framework Center) compiled the unchanged `Hello.cp` (Dev > Compile) on Windows 11, and executing the exported command `Hello.Say` (Dev > Execute) wrote Hello, World! to the BlackBox Log. [Evidence](verification/native_20261218_blackbox_172.json), [screenshot of the Log text](verification/native_20261218_blackbox_log_text.png). The screenshot shows text of BlackBox, whose [BSD 2-Clause notice](../../site/screenshots/BlackBox-BSD-2-Clause.txt) applies.

## Earlier run on November 18, 2026 (Gardens Point Component Pascal JVM v1.4.07, unofficial, superseded)

The compatible Component Pascal JVM compiler compiled the original module. Calling its exported Say procedure executed the original code, with a recorded headless StdLog adapter.

Run `gpcp StdLog.cp; gpcp Hello.cp; javac Check.java; java Check`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `Component Pascal`, type `programming`, `language_id: 67`.

Export the Hello.Say command in Component Pascal and write Hello, World! to the BlackBox log.

## Toolchain and reproduction

Required native toolchain unavailable or not configured, unavailable version / not verified. Test environment: **Windows x64**.

This module explicitly chooses that Component Pascal runtime; GPCP console is a different library and is not assumed.

Command/procedure from the example directory, except the build directory explicitly indicated:

```text
BlackBox Component Builder: open Hello.cp as a module of a working copy; compile the module; invoke the Hello.Say command and check the log.
```

Expected result: Module compiled; command Hello.Say available; log with Hello, World! and a newline.

## Status and evidence

Artifact **created**; syntax verification **pending**; behavioral verification **pending**.

Say* is an exported procedure without arguments, which can be used as a BlackBox command. StdLog.String and StdLog.Ln are output operations.

Remaining requirements:

- BlackBox Component Builder with the StdLog library is unavailable; module compilation/invocation is pending.

Actual log: [native.json](verification/native.json), with commands, exit codes, stdout/stderr,
toolchain versions and SHA-256 values for the artifacts. The `path_normalization` property documents
local path replacements. `<corpus>` identifies the related files included in the
final corpus, which were first verified in the staging directory.
The sources remain those identified by checksums. Availability checks of the
tools alone do not attest parsing or execution.
Dependencies and products stay in the work directory and are not included in the corpus.

## Primary sources

- [https://blackboxframework.org/](https://blackboxframework.org/)
- [https://github.com/BlackBoxCenter/blackbox](https://github.com/BlackBoxCenter/blackbox)
- [https://www.oberon.ch/pdf/CP-Lang.pdf](https://www.oberon.ch/pdf/CP-Lang.pdf)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.cp` | [Hello.cp](Hello.cp) Syntax and behavior verified |
| `.cps` | [hello.cps](variants/ext-cps-2e637073/hello.cps) created; verification pending |

</details>
