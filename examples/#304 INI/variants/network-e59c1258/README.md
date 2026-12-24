# 0304: INI: `.network`

Role: systemd-networkd configuration with an illustrative interface name.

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

- `hello.network`: `a2bf105169ebcbc5a0ceb4fd1965e538720349a4e7b5bbde50ef7e678c39ea11`

Primary sources:

- https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html
- https://docs.python.org/3/library/configparser.html
