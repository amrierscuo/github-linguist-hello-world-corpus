# 0324: JSON: `.geojson`

Role: GeoJSON Feature with a Point and a descriptive property.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Python 3.13.9 json standard library. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
python -m json.tool hello.geojson; then use the schema's original validator/reader (JSON parsing does not prove the product schema).
```

Expected result: JSON document recognized in the specific schema; greeting in the indicated field.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The language parser accepted the file; the application-specific schema, loader and semantics remain unverified.

SHA-256 of variant files:

- `hello.geojson`: `7d6a3e34642a7d6b6caac32155d1e574091b3372d94be1a653bfd6a84024d3c9`

Primary sources:

- https://www.rfc-editor.org/rfc/rfc7946
- https://www.rfc-editor.org/rfc/rfc8259

Additional test actually performed:

Real JSON/JSON Lines parsing of the canonical grammar only; no project/application configuration schema has been validated.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: 3.13.9
