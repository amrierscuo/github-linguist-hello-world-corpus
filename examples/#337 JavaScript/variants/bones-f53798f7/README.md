# 0337: JavaScript: `.bones`

Role: Textual JavaScript source of the canonical language; loader/framework integration and any proprietary build schema not verified.

Origin: Byte-identical copy of the original corpus source: examples/#337 JavaScript/hello.js.

Required toolchain: Node.js 22.20.0. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
node --check < hello.bones; node < hello.bones
```

Expected result: stdout Hello, World! and LF, exit 0.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `true`. Greeting data or configuration alone does not establish execution.

Blockers:

- Test limited to Node via stdin: the loader/framework that owns the suffix is not verified.
- Any test done via stdin concerns JavaScript; no compatibility of .bones loader / .jsb or application build scheme is established.

SHA-256 of variant files:

- `hello.bones`: `dcc62e4a18325773332e645365de256e46ae08fd1609ff72edd1d7367ed4b632`

Primary sources:

- https://nodejs.org/api/cli.html
- https://github.com/github-linguist/linguist/tree/main/samples/JavaScript
- https://nodejs.org/api/console.html#consolelogdata-args

Additional test actually performed:

Node parsed and executed the original JavaScript via stdin. Stdout contained exactly Hello, World! followed by LF. This does not verify proprietary loaders for the suffix.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: v22.20.0
