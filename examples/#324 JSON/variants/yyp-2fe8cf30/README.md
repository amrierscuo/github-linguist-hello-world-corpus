# 0324: JSON: `.yyp`

Role: JSON data of the canonical language, with the extension associated by languages.yml. Application schema not verified.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Python 3.13.9 json standard library. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
python -m json.tool hello.yyp
```

Expected result: JSON object with greeting Hello, World!; no promise of validity for the associated application.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The language parser accepted the file; the application-specific schema, loader and semantics remain unverified.
- The GameMaker project scheme is not verified; the data does not claim to be an initiable project.

SHA-256 of variant files:

- `hello.yyp`: `ea6a04019de5767c9316a9ae80fd4542ed54fb1a46621d4d70e007299d1000fa`

Primary sources:

- https://www.rfc-editor.org/rfc/rfc8259
- https://manual.gamemaker.io/

Additional test actually performed:

Real JSON/JSON Lines parsing of the canonical grammar only; no project/application configuration schema has been validated.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: 3.13.9
