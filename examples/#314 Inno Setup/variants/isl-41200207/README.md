# 0314: Inno Setup: `.isl`

Role: Inno Setup messages file: localized override of the WelcomeLabel1 message.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Inno Setup ISCC; version to be recorded. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
ISCC driver.iss; start the installer only in a test environment to read WelcomeLabel1
```

Expected result: The wizard's initial message contains Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `driver.iss`: `27b0d587ceff68c99ddd4f95c40a3558eb94b63c82a00b098b9cff0ce483b7e7`
- `hello.isl`: `f7eed62fa011bddb6269cbbb42e0bfef5ddffedf20ae83d734d303a7207be7be`

Primary sources:

- https://jrsoftware.org/ishelp/topic_messagessection.htm
- https://jrsoftware.org/ishelp/topic_setupsection.htm
- https://jrsoftware.org/ishelp/topic_scriptevents.htm
- https://jrsoftware.org/ishelp/topic_isxfunc_msgbox.htm
