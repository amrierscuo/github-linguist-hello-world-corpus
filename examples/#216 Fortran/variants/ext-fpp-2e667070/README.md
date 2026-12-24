# 0216 Fortran: variant `.fpp`

## Latest recorded verification

**Syntax and behavior verified** for `.fpp`. Compiled and ran the exact variant with the declared fixed or free source form; .fpp also used the compiler preprocessor. [Recorded evidence](../../verification/native_20261104_followup_2e667070.json).

Role: fixed-form Fortran; the role of .fpp includes preprocessing but the model does not require macros.

Variant type: **alias**. Byte-identical copy of examples/#216 Fortran/hello.f

Byte-identical copy of the stated model: byte equality is not equivalent to a new toolchain test on the new suffix.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
gfortran -x f77 -ffixed-form -cpp hello.fpp -o <output>/hello; <output>/hello
```

Expected result: Compile/run exit 0; exact greeting followed by a newline.

## Earlier status and evidence
Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://gcc.gnu.org/onlinedocs/gfortran/Fortran-Dialect-Options.html](https://gcc.gnu.org/onlinedocs/gfortran/Fortran-Dialect-Options.html)
- [https://gcc.gnu.org/onlinedocs/gfortran/](https://gcc.gnu.org/onlinedocs/gfortran/)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
