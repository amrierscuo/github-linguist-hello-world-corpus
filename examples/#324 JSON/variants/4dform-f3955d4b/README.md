# 0324: JSON: `.4DForm`

Role: 4D form with a static text object, in the Sources/Forms/Greeting/form.4DForm hierarchy.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Python 3.13.9 json standard library. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
python -m json.tool hello.4DForm; then use the schema's original validator/reader (JSON parsing does not prove the product schema).
```

Expected result: JSON document recognized in the specific schema; greeting in the indicated field.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The language parser accepted the file; the application-specific schema, loader and semantics remain unverified.

SHA-256 of variant files:

- `hello.4DForm`: `0030ae7e45ad7e663d323055ba64dbf1819bd8fb5b3b4d8c15f0f4036f4fbf89`

Primary sources:

- https://developer.4d.com/docs/18/FormObjects/text
- https://developer.4d.com/docs/18/Project/architecture
- https://www.rfc-editor.org/rfc/rfc8259

Additional test actually performed:

Real JSON/JSON Lines parsing of the canonical grammar only; no project/application configuration schema has been validated.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: 3.13.9
