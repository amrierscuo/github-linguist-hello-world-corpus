# 0344: Jolie: `.iol`

Role: Jolie include interface: type declaration and one-way GreetingPort; implementation in the fixture.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Required genuine toolchain not available/configured, unavailable / not verified. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Jolie: include hello.iol in a test project and compile the interface; send greet with Hello, World! only if a host is available
```

Expected result: Interface accepted and Greeting string data

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.iol`: `1ed4d8c1416ca7dc3ee7d5f6768f912bfa55331199ff1973a4e74f6ac46f9816`

Primary sources:

- https://docs.jolie-lang.org/v1.13.x/language-tools-and-standard-library/basics/interfaces.html
- https://www.jolie-lang.org/
- https://docs.jolie-lang.org/v1.12.x/language-tools-and-standard-library/basics/fault-handling/scopes-and-faults/README.html
- https://github.com/jolie/jolie
