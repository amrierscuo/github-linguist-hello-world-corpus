# #216 Fortran

## Latest recorded verification

Latest extension checks:
- `.f77`: Compiled and ran the exact variant with the declared fixed or free source form; .fpp also used the compiler preprocessor. [Evidence](verification/native_20261104_followup_2e663737.json).
- `.for`: Compiled and ran the exact variant with the declared fixed or free source form; .fpp also used the compiler preprocessor. [Evidence](verification/native_20261104_followup_2e666f72.json).
- `.fpp`: Compiled and ran the exact variant with the declared fixed or free source form; .fpp also used the compiler preprocessor. [Evidence](verification/native_20261104_followup_2e667070.json).

Canonical entry `Fortran`, type `programming`, language_id `107`.

Compile a fixed-form Fortran program and write a concatenated string of thirteen characters.

## Toolchain and reproduction

GNU Fortran compiler extracted locally from Ubuntu, GNU Fortran (Ubuntu 13.3.0-6ubuntu2 ~ 24.04.1 ) 13.3.0. Test environment: **Ubuntu 24.04 WSL2/Linux x86_64**.

GNU Fortran 13.3.0 on Ubuntu 24.04. The test uses the locally extracted compiler, local Fortran libraries and the GCC 13 assembler/linker. The lines respect the columns of the fixed form.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
gfortran -std=legacy -ffixed-form hello.f -o build/hello; ./build/hello
```

Expected result: Compile/run exit 0; exact greeting followed by a newline.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The canonical Fortran entry uses the fixed form format here; CHARACTER*13 and WRITE with format A produce the greeting without additional padding.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final location of the
sources verified in staging. Tool availability checks alone do not establish parsing
or execution. Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://gcc.gnu.org/onlinedocs/gfortran/Fortran-Dialect-Options.html](https://gcc.gnu.org/onlinedocs/gfortran/Fortran-Dialect-Options.html)
- [https://gcc.gnu.org/onlinedocs/gfortran/](https://gcc.gnu.org/onlinedocs/gfortran/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.f` | [hello.f](hello.f) verified |
| `.f77` | [hello.f77](variants/ext-f77-2e663737/hello.f77) syntax and behavior verified |
| `.for` | [hello.for](variants/ext-for-2e666f72/hello.for) syntax and behavior verified |
| `.fpp` | [hello.fpp](variants/ext-fpp-2e667070/hello.fpp) syntax and behavior verified |