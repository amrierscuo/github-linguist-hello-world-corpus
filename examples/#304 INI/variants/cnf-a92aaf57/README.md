# 0304: INI: `.cnf`

Role: MySQL option file: the greeting is a descriptive comment, no connection.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Python 3.13.9 stdlib configparser. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Examine the file with the product's original reader. For systemd units: systemd-analyze verify FILE (offline only; do not install/start).
```

Expected result: Configuration recognized; the greeting is in the indicated value/description, not a runtime test.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.cnf`: `e92d016c44c88858ab34f986ff796a77da84753467d0df9d136bc760602a2291`

Primary sources:

- https://dev.mysql.com/doc/refman/8.0/en/option-files.html
- https://docs.python.org/3/library/configparser.html
