# Extension pair checks on December 13, 2026

These checks cover extension pairs only; the main-sample counts stay at 830 of 836.

See the [previous pair checkpoint](VERIFICATION_20261212_PAIRS.md).

- **#513 Ox `.oxo`**. Ox Console 9.30 compiled the main sample into `hello.oxo` with `oxl -c`; run alone, the object printed exactly Hello, World!. This adds the artifact for a pair that had none. [Evidence](../examples/%23513%20Ox/verification/native_20261213_oxconsole_oxo.json).
- **#513 Ox `.ox` and `.oxh`**. The same toolchain ran the main `hello.ox` and the variant that includes `hello.oxh`; both printed exactly Hello, World!. [Evidence](../examples/%23513%20Ox/verification/native_20261213_oxconsole_oxo.json).
- **#304 INI `.frm`**. MySQL 5.7.44 wrote the view descriptor `hello.frm`; copied into a freshly initialized server, `SELECT * FROM fresh.hello` returned exactly Hello, World!. This adds the artifact for a pair that had none. [Evidence](../examples/%23304%20INI/verification/native_20261213_mysql57_view_frm.json).

1,741 of 1,749 language and extension pairs now have a file, and 976 have verified behavior.
