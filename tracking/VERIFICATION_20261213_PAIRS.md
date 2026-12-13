# Extension pair checks on December 13, 2026

These checks cover extension pairs only; the main-sample counts stay at 830 of 836.

See the [previous pair checkpoint](VERIFICATION_20261212_PAIRS.md).

- **#513 Ox `.oxo`**. Ox Console 9.30 compiled the main sample into `hello.oxo` with `oxl -c`; run alone, the object printed exactly Hello, World!. This adds the artifact for a pair that had none. [Evidence](../examples/%23513%20Ox/verification/native_20261213_oxconsole_oxo.json).
- **#513 Ox `.ox` and `.oxh`**. The same toolchain ran the main `hello.ox` and the variant that includes `hello.oxh`; both printed exactly Hello, World!. [Evidence](../examples/%23513%20Ox/verification/native_20261213_oxconsole_oxo.json).
- **#304 INI `.frm`**. MySQL 5.7.44 wrote the view descriptor `hello.frm`; copied into a freshly initialized server, `SELECT * FROM fresh.hello` returned exactly Hello, World!. This adds the artifact for a pair that had none. [Evidence](../examples/%23304%20INI/verification/native_20261213_mysql57_view_frm.json).
- **#520 PLSQL `.plb`**. Oracle's PL/SQL Wrapper 23.26.4 wrapped the corpus procedure into `hello.plb`. This adds the artifact for a pair that had none; syntax and behavior wait for an Oracle Database run. [Creation record](../examples/%23520%20PLSQL/verification/creation_20261213_oracle_wrap_plb.json).
- **#520 PLSQL, all 16 pairs**. Oracle AI Database 26ai Free 23.26.4 ran `hello.sql` and every variant, including the wrapped `hello.plb`, in an empty schema; each printed exactly Hello, World! with no compilation errors. [Evidence](../examples/%23520%20PLSQL/verification/native_20261213_oracle_free_plsql.json).
- **#570 Python `.xpy`**. Following the Antelope make rule in the official antelope_contrib repository, `hello.xpy` is plain Python; Python 3.13.7 ran it and printed exactly Hello, World!. [Evidence](../examples/%23570%20Python/verification/native_20261213_python_xpy.json).
- **#787 XPages `.xsp.metadata`**. `Greeting.xsp.metadata` is a DXL note for the main sample; it validates against HCL's official domino_9_0_1.dtd, as does the Linguist sample. Syntax only; there is no behavior to run. [Evidence](../examples/%23787%20XPages/verification/native_20261213_dxl_dtd_xsp_metadata.json).
- **#570 Python `.lmi`**. lmishell from openlmi-tools 0.10.4 ran `hello.lmi` and printed exactly Hello, World!. [Evidence](../examples/%23570%20Python/verification/native_20261213_lmishell_lmi.json).

1,745 of 1,749 language and extension pairs now have a file, and 994 have verified behavior.
