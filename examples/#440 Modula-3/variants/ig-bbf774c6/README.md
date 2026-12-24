# 0440: Modula-3: `.ig`

Role: Modula-3 generic: formal interface parameter T and instantiation with Text; not a simple .m3 module.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: Critical Mass Modula-3 cm3 and libm3. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
cm3 with the fixture's m3makefile; ./hello
```

Expected result: stdout Hello, World! and newline.

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `Greeting.ig`: `7cd1246d92461256f6b4b256a7829a3e8a2a13085e07bc8e284a4a5539b36b25`
- `Greeting.mg`: `d8ccfec665689d926b0877ab34c79092148f18369b824dd0b9168a515e0fd117`
- `Main.m3`: `90299d575bd37e7dd629c4bca9aa8ca566a115c633c742fe14d61b1efe9e5e86`
- `TextGreeting.i3`: `714270937ae73c8195cf4dcfaf070130ac12737c2bc99fbcf37c7609b5ce16ee`
- `TextGreeting.m3`: `79bc59da58195e2238a75456e78e2471196cb542e921b460361779901d73ef33`
- `m3makefile`: `813bd87cb8c5e3db7f5d0a923fec3ce654f7954c21f709dceadd6b48492b94a1`

Primary sources:

- https://www.cs.purdue.edu/homes/hosking/m3/reference/complete/m3-defn-complete.pdf
- https://github.com/modula3/cm3
