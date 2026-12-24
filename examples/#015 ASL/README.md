# #015 ASL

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

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.asl` | [hello.asl](hello.asl) verified |
| `.dsl` | [hello.dsl](variants/ext-dsl-2e64736c/hello.dsl) created; verification pending |
