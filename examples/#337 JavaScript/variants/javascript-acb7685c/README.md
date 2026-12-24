# 0337: JavaScript: `.javascript`

Role: JavaScript source or fragment of the ECMAScript subset with console.log; no descriptor or binary format is implied.

Origin: Byte-identical copy of the original corpus source: examples/#337 JavaScript/hello.js.

Required toolchain: Node.js 22.20.0. The log records the version used for the check. Other application environments remain unverified.

Proposed verification procedure, not performed, from the variant directory:

```text
node --check hello.javascript (for unsupported suffixes: read the text via vm.Script); run in the same console/ECMAScript host as the source
```

Expected result: stdout Hello, World! and LF, exit 0.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `true`. Greeting data or configuration alone does not establish execution.

Blockers:

- Test limited to Node via stdin: the loader/framework that owns the suffix is not verified.

SHA-256 of variant files:

- `hello.javascript`: `dcc62e4a18325773332e645365de256e46ae08fd1609ff72edd1d7367ed4b632`

Primary sources:

- https://nodejs.org/api/console.html#consolelogdata-args

Additional test actually performed:

Node parsed and executed the original JavaScript via stdin. Stdout contained exactly Hello, World! followed by LF. This does not verify proprietary loaders for the suffix.

Log: `verification/native.json`. The proposed procedures above that were not run are distinct from the commands recorded in the log.

Tool/version observed: v22.20.0
