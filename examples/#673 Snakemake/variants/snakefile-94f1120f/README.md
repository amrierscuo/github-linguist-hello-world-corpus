# 0673: Snakemake: `.snakefile`

Textual variation of the same format, with canon suffix .snakefile.

Origin: copy of the original `examples/#673 Snakemake/Snakefile` file.

Main artifact: `Snakefile.snakefile`.

Planned check, from the variant folder:

```text
snakemake --snakefile Snakefile.snakefile --cores 1 hello
```

Expected result: workflow executed successfully and line Hello, World!.

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://snakemake.readthedocs.io/en/stable/snakefiles/rules.html](https://snakemake.readthedocs.io/en/stable/snakefiles/rules.html)
