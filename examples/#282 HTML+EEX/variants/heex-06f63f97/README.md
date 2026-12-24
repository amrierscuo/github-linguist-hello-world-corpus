# 0282: HTML+EEX: `.heex`

Role: HTML-aware HEEx template; uses Phoenix assigns instead of local EEx variables.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Elixir1.14.0, Erlang/OTP25 and ERTS13.2.2.5, Ubuntu packages. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
Phoenix.Component: embed_templates; render the template with assigns audience="World" and convert to HTML
```

Expected result: <p>Hello, World!</p>

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.heex`: `738e9c2e7a79a1b3f9f8d47f0db8f16ddb919f21c2c04cb87ed69e9f300d2cbe`

Primary sources:

- https://hexdocs.pm/phoenix_live_view/Phoenix.Component.html
- https://hexdocs.pm/eex/EEx.html
- https://elixir-lang.org/
