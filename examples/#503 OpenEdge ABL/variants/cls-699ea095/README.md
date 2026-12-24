# 0503: OpenEdge ABL: `.cls`

Role: ABL class with static method Greeting, distinct from the .p procedure.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Progress OpenEdge ABL. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
OpenEdge: compile CorpusGreeting.cls and driver.p; run driver in a test session
```

Expected result: Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `CorpusGreeting.cls`: `3aef1f12e6194253b8816630a77925b91adb49c0dd217b549995866241085261`
- `driver.p`: `50db11866901900381077e0c98deb980df85de30cfdc2f8c0e9be7b9db3ec34c`

Primary sources:

- https://docs.progress.com/bundle/abl-reference/page/CLASS-statement.html
- https://docs.progress.com/bundle/abl-reference/page/MESSAGE-statement.html
