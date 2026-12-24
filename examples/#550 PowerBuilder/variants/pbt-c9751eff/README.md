# 0550: PowerBuilder: `.pbt`

Role: PowerBuilder target: AppName and LibList, text descriptor that refers to a library to be created in the work.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: original Appeon PowerBuilder; version to be recorded. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
PowerBuilder: create corpus_hello.pbl in the work, import corpus_hello.sra and open hello.pbt
```

Expected result: Target of the test application that shows Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.
- The .pbl bookcase requires original creation PowerBuilder; a fictitious track is not distributed.

SHA-256 of variant files:

- `corpus_hello.sra`: `d23ab37da300ef38690905e9198640b61f22f0402ed11965d556f548ab7a6c18`
- `hello.pbt`: `a4b149e6f77eba43aae01d751cebd8fc08235db285dc2e7134429ef390de9507`

Primary sources:

- https://docs.appeon.com/pb2019r3/pbug/ch02s01.html
- https://www.appeon.com/system/files/product-manual/powerscript_reference_v2021.pdf
