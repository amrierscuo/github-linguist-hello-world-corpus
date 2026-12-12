# Extension pair checks on December 12, 2026

These checks cover extension pairs only; the main-sample counts stay at 830 of 836.

See the [main-sample checkpoint](VERIFICATION_20261212_830.md).

- **#741 VBA `.frm`**. Excel's VBA editor created and exported `HelloForm.frm` with its `HelloForm.frx` form stream; imported into a new workbook, the form's label read exactly Hello, World!. This adds the artifact for a pair that had none. [Evidence](../examples/%23741%20VBA/verification/native_20261212_excel_frm_cls.json).
- **#741 VBA `.cls`**. The LF-only `hello.cls` imported as a standard module and failed to compile; converted to the CR LF line endings that VBA exports use, it imported as a class and `Message()` returned exactly Hello, World!. [Evidence](../examples/%23741%20VBA/verification/native_20261212_excel_frm_cls.json).

1,739 of 1,749 language and extension pairs now have a file, and 972 have verified behavior.
