# 0324: JSON: `.topojson`

Role: TopoJSON Topology with one Point, without arcs because they are not needed.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Python 3.13.9 json standard library. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
python -m json.tool hello.topojson; then use the schema's original validator/reader (JSON parsing does not prove the product schema).
```

Expected result: JSON document recognized in the specific schema; greeting in the indicated field.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The language parser accepted the file; the application-specific schema, loader and semantics remain unverified.

SHA-256 of variant files:

- `hello.topojson`: `f7b6ed49bbff3cf751f08c0398187d960f1d61665ed0f44d1ca4a0df8eac3b7b`

Primary sources:

- https://github.com/topojson/topojson-specification
- https://www.rfc-editor.org/rfc/rfc8259

Additional test actually performed:

Real JSON/JSON Lines parsing of the canonical grammar only; no project/application configuration schema has been validated.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: 3.13.9
