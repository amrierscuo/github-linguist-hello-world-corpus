# 0703: TSV: `.vcf`

Variant Call Format: Synthetic data in TSV columns with VCF header and GREETING field; not a vCard.

Origin: original example written for the role of this suffix.

Main artifact: `hello.vcf`.

Planned check, from the variant folder:

```text
bcftools view hello.vcf -Ov -o work/parsed.vcf
```

Expected result: VCF accepted and INFO.GREETING decodes Hello, World!

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://samtools.github.io/hts-specs/VCFv4.3.pdf](https://samtools.github.io/hts-specs/VCFv4.3.pdf)
