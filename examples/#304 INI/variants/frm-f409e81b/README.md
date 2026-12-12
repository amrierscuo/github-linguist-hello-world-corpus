# 0304: INI: `.frm`

## Latest recorded verification

**Syntax and behavior verified** for `.frm`. hello.frm is the view descriptor that MySQL 5.7.44 wrote for CREATE VIEW hello AS SELECT 'Hello, World!' AS greeting; it is the key=value text format that Linguist classifies as INI. Copied into an empty database of a second, freshly initialized server, SELECT * FROM fresh.hello returned exactly Hello, World! and SHOW CREATE VIEW rebuilt the definition. A copy whose query line said Hello, MySQL! returned Hello, MySQL!, so the server reads the file; a broken TYPE line was rejected, and a copy with the query line removed crashed the server. [Recorded evidence](../../verification/native_20261213_mysql57_view_frm.json).

File: [hello.frm](hello.frm), written by MySQL 5.7.44.

Check: Copy hello.frm into an empty database folder of a MySQL 5.7 server, then run SELECT * FROM <database>.hello.

<details>
<summary>Earlier status</summary>

Role: Variant with ruolo/formato distinct from the main source.

Provenience: Only block documentation; no artifact with required extension was manufactured.

Required toolchain: Python 3.13.9 stdlib configparser. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, by the directory of the variant:

```text
Disponibilità del tool originale necessaria; consultare gli impedimenti.
```

Expected result: To check with the native format after the block resolution.

Individual status: artifact created `false`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The extension includes MySQL view descriptor and legacy binary table file. Without genuine export from a compatible server version, no internal metadata such as timestamp, checksum or SQL -mode are invented.

Primary sources:

- https://dev.mysql.com/doc/refman/5.7/en/innodb-multi-versioning.html
- https://github.com/github-linguist/linguist/blob/main/samples/INI/metrics.frm
- https://docs.python.org/3/library/configparser.html

</details>
