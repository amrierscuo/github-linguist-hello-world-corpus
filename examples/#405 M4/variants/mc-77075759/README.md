# 0405: M4: `.mc`

Role: m4/sendmail configuration: greeting in VERSIONID, not a renamed m4 main.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: GNU M4 extracted Ubuntu package. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
From the sendmail-cf distribution: m4 hello.mc > hello.cf (offline; do not start sendmail)
```

Expected result: Textual sendmail configuration with the greeting's VERSIONID

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.mc`: `ac14cf978206c61aa6836be1be472547b2b93f3e26faa81debd8b5c24f141586`

Primary sources:

- https://www.sendmail.org/~ca/email/doc8.12/cf/m4/README
- https://www.gnu.org/software/m4/manual/m4.html
