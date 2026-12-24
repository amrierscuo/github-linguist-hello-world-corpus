# 0304: INI: `.container`

Role: Podman Quadlet descriptor; illustrative local image not present.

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

- `hello.container`: `03275b3a551029e24addf823b458ab3a4d7bc3ca840ac6a7751d9be7b9c25d4b`

Primary sources:

- https://docs.podman.io/en/latest/markdown/podman-systemd.unit.5.html
- https://docs.python.org/3/library/configparser.html
