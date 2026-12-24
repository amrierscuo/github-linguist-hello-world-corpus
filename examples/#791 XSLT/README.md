# #791 XSLT

## Latest recorded verification

Latest extension checks:
- `.xslt`: libxslt via lxml: compile stylesheet and apply it to the original XML; exact greeting. [Evidence](verification/native_20261104_followup_2e78736c74.json).

Canonical entry and order from reference/languages.yml. The source and fixtures are original.

## Goal

Apply XSLT1.0 to XML and produce Hello, World!.

The XSLT processor compiles the stylesheet and evaluates concat on the /audience content of the original fixture.

## Toolchain and reproduction

lxml6.1.3 with original libxslt

Commands from the example folder; use tools installed in PATH and a temporary copy for build/output. The test dependencies are isolated in work.

```text
python verify.py
```

## Expected result and status

Hello, World! as the text result of the transformation.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The verification/toolchain.json log records SHA-256 of the sources, provenance and versions, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://www.w3.org/TR/1999/REC-xslt-19991116

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.xslt` | [hello.xslt](variants/xslt-6c8e89da/hello.xslt) syntax and behavior verified |
| `.xsl` | [hello.xsl](hello.xsl) verified |
