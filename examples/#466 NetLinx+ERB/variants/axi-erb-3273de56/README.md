# 0466: NetLinx+ERB: `.axi.erb`

Role: ERB template of a NetLinx include with greeting function and audience assignment, not an .axs program.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: original ERB Ruby3.2.3; NetLinx compiler/runtime not set up. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
ruby render.rb; then NetLinx Studio include of hello.axi in the test project
```

Expected result: Include generated with Hello, World!; controller runtime pending

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.axi.erb`: `8c2441b28ea9f2841dbd7201f8b3b2d25a62270aaa3d78f438f0ab89d80c24f5`
- `render.rb`: `710ac885e567c3889f2fb6584fc759c193dd42d50c243cd2feaae3f6ff7df69e`

Primary sources:

- https://docs.ruby-lang.org/en/3.2/ERB.html
- https://www.amx.com/ko/site_elements/amx-language-reference-guide-netlinx-programming-language
