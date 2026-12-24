# 0418: Markdown: `.livemd`

Role: Livebook Markdown notebook with section and executable Elixir cell, not an invented recorded output.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Python 3.13.9 + markdown-it-py 4.2.0. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Livebook: import hello.livemd and evaluate the cell
```

Expected result: Hello, World! in the cell

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.livemd`: `7762dbb562980095688ba0cb1a3e2d32a94456bf9d09678c8ae8568649b3d676`

Primary sources:

- https://github.com/livebook-dev/livebook
- https://spec.commonmark.org/0.31.2/
- https://github.com/executablebooks/markdown-it-py
