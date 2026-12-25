# #015 ASL

## Verification status

Syntax and behavior: **verified** on December 25, 2026 with ACPICA iasl and acpiexec 20250807.

## Official run on December 25, 2026

ACPICA is Intel's reference implementation of ACPI. `verify.ps1` compiled the unchanged file with `iasl` and ran its method with `acpiexec`:

```text
> powershell -NoProfile -File verify.ps1 -AcpicaDirectory <acpica-directory> -BuildDirectory <new-build-directory>
Compilation successful. 0 Errors, 0 Warnings, 0 Remarks, 0 Optimizations
ACPI Debug:  "Hello World"
  [String] Length 0B = "Hello World"
PASS: ASL compiled and HWLD printed and returned Hello World
```

A copy without a closing quote was refused: ASL compilation failed. A copy with another greeting and a copy that sleeps for 40 seconds were refused too. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51842337170/job/160275766030) and [commands, output and SHA-256](verification/native_20261225_official.json).

Limits:

- The messages of `verify.ps1` were Italian. They were translated into English on this day; `hello.asl` did not change.
- `verify.ps1` was also corrected. With a broken file, Windows PowerShell stopped at the first line that `iasl` wrote to its error stream, before the message of the script.
- The method ran in the ACPICA simulator, not in the firmware of a computer.

## Earlier run on October 8, 2026

The same programs on Windows 11 gave the same result. [Evidence](verification.log).

<details>
<summary>Earlier instructions and evidence</summary>

This entry indicates **ACPI Source Language**. `hello.asl` defines an SSDT table
with the `HWLD` method, which writes `Hello World` to the Debug object and returns the same string.
The test uses the ACPICA interpreter in user space.

Toolchain verified: ACPICA `iasl` and `acpiexec`, version **20250807**, Windows x64.
The tools are available in the [official ACPICA release](https://github.com/open-acpica/acpica/releases/tag/20250807)
( `iasl-win-20250807.zip` archive) and are not included in the corpus.

From the example folder, with ACPICA executables in PATH:

```powershell
iasl hello.asl
acpiexec -b "execute HWLD" hello.aml
```

To automatically verify the result, producing artifacts in
a new folder external to the example:

```powershell
powershell -NoProfile -File .\verify.ps1 -AcpicaDirectory C:\tools\acpica -BuildDirectory C:\temp\asl-check
```

Expected result: compilation without errors; the user log contains
`ACPI Debug: "Hello World"` and `[String] Length 0B = "Hello World"`.
syntax and behavior verified: **yes**, see `verification.log`.
The check concerns this method in the ACPICA simulator; it is not an
integration test in the firmware of a machine.

Primary reference: [ACPI Source Language Reference, UEFI Forum](https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/19_ASL_Reference/ACPI_Source_Language_Reference.html).

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.asl` | [hello.asl](hello.asl) verified |
| `.dsl` | [hello.dsl](variants/ext-dsl-2e64736c/hello.dsl) created; verification pending |
