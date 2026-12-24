# 0015 ASL: variant `.dsl`

Role: Textual alias of the same format and the same program/dataset as the original model.

Variant type: **alias**. Byte-identical copy of examples/#015 ASL/hello.asl

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
iasl hello.dsl; execute the original ACPI method with acpiexec on the external result.
```

Expected result: 0 errors; ACPI Debug: "Hello World"; string return Hello World.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/19_ASL_Reference/ACPI_Source_Language_Reference.html](https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/19_ASL_Reference/ACPI_Source_Language_Reference.html)
- [https://github.com/open-acpica/acpica/releases/tag/20250807](https://github.com/open-acpica/acpica/releases/tag/20250807)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
