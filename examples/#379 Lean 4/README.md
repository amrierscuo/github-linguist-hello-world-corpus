# #379 Lean 4

Entry and canonical order of the corpus's `reference/languages.yml`. Sources and fixtures are original.

## Goal

Verify the greeting_length theorem in Lean4 and print Hello, World!.

Use String, IO Unit and the Lean4 decide tactic. The 4.0.0 distribution is kept separate from compiler 3.51.1; the theorem and main are verified by their respective original environments.

## Toolchain and reproduction

Lean4.0.0 official Linux

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
lean hello.lean
```

```text
lean --run hello.lean
```

## Expected result and status

The kernel accepts greeting.length = 13; stdout Hello, World! followed by newline.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://lean-lang.org/documentation/
- https://github.com/leanprover/lean4/releases/tag/v4.0.0

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.lean` | [hello.lean](hello.lean) verified |
