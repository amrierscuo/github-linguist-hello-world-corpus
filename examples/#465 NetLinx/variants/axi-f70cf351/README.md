# 0465: NetLinx: `.axi`

Role: Includes NetLinx with Greeting function, .axs driver distinct from the main program.

Origin: Original source written for the specific role of the variant, using the mentioned documentation.

Toolchain: AMX NetLinx Studio 3.5 build 960, command-line compiler `nlrc.exe` 2.5.2.300.

Check performed, from a temporary copy of the variant folder:

```text
nlrc.exe "driver.axs"
```

Result: `driver.axs`, which includes `hello.axi`, compiled with 0 errors and 0 warnings (8788 bytes of compiled code). See the [evidence](../../verification/native_20261213_nlrc_main.json).

Expected result on a controller: Hello, World! on the diagnostic device 0.

Individual status: artifact created `true`, syntax verified `true`, behavior verified `false`.

Blockers:

- No AMX NetLinx controller is available, so the compiled driver has not run.

SHA-256 of variant files:

- `driver.axs`: `d7f6df75a1927e6c9c3be0ca8b75a6fc288b03fb6b20a8e3f4513a677f445720`
- `hello.axi`: `659530a33cde8889dd81a15934209d09fee090ff23e22ef51174995ae668b5b2`

Primary sources:

- https://www.amx.com/en/site_elements/netlinx-programming-language-reference-guide
- https://www.amx.com/ko/site_elements/amx-language-reference-guide-netlinx-programming-language
