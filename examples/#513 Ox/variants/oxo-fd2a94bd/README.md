# 0513: Ox: `.oxo`

## Latest recorded verification

**Syntax and behavior verified** for `.oxo`. hello.oxo is the Ox object file that oxl -c produced from the unchanged main sample hello.ox, compiled at the neutral path /tmp/oxo/hello.ox, which the object records. Two builds gave the same bytes. Run on its own in a folder with no .ox source, oxl hello.oxo printed exactly Hello, World! after the Ox banner and exited 0. An object built from a copy that printed Hello, Ox! printed Hello, Ox!, so the output comes from the object; a copy with the semicolon removed failed to compile with ';' expected but found }. [Recorded evidence](../../verification/native_20261213_oxconsole_oxo.json).

File: [hello.oxo](hello.oxo), written by Ox Console 9.30 (`oxl -c hello`).

Check: oxl hello.oxo (in a folder that holds only hello.oxo).

<details>
<summary>Earlier status</summary>

Role: Variant with ruolo/formato distinct from the main source.

Provenience: Only block documentation; no artifact with required extension was manufactured.

Required toolchain: Ox Console/OxMetrics and oxstd. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, by the directory of the variant:

```text
Disponibilità del tool originale necessaria; consultare gli impedimenti.
```

Expected result: To check with the native format after the block resolution.

Individual status: artifact created `false`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- Ox object compiled: requires original compilation of the target version; no binary or .ox source is produced.

Primary sources:

- https://www.doornik.com/page_download.html
- https://www.doornik.com/ox/ox.html

</details>
