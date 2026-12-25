# #080 Browserslist

Canonical entry from the corpus's `reference/languages.yml`. The reference and its order remain unchanged. The source was written for this example.

## Goal

Resolve a Browserslist configuration into two explicit and deterministic targets.

Browserslist is a target configuration format, so the relevant result is the browser selection. .browserslistrc is read and resolved by the authentic Browserslist library; verify.cjs only checks the produced list. Explicit versions avoid date-dependent queries.

## Toolchain and reproduction

Browserslist 4.29.3; Node.js 22.20.0

Command from the example folder, with the toolchain indicated available in the PATH. Run the build in a temporary copy to keep the generated files out of the corpus.

```text
node verify.cjs <node_modules-directory-with-browserslist>
```

## Expected result and status

chrome 100
firefox 100
PASS: expected explicit browser targets

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records actual commands, versions/origin of the toolchain, exit codes, stdout/stderr and SHA-256 of the tested sources.

## Primary sources

- https://github.com/browserslist/browserslist
