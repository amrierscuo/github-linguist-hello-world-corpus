# 0425: Mercury: `.moo`

Role: Original Moose grammar, not an ordinary Mercury program: it recognizes the token hello and returns a string attribute with the greeting.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Mercury mmc and installed runtime grade. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Original Moose: moose hello.moo > hello.m; then compile the generated module with mmc. For a semantic test, implement parser_state with stream [hello,eof] and invoke the generated parse.
```

Expected result: The generator produces Mercury with parse_result greeting("Hello, World!") for the tokens hello,eof; execution pending.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.
- The grammar is documented; the execution of the generator and the parser_state driver is lacking, so both flags remain false.

SHA-256 of variant files:

- `hello.moo`: `a8ff8e11682f83328cb82f3241093992df3f7571ab1abef29373ab8194732d5d`

Primary sources:

- https://raw.githubusercontent.com/Mercury-Language/mercury/master/extras/moose/README
- https://raw.githubusercontent.com/Mercury-Language/mercury/master/extras/moose/samples/expr.moo
- https://www.mercurylang.org/information/doc-latest/mercury_user_guide/Hello-world.html
