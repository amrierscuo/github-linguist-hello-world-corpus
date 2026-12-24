# 0214 Formatted: variant `.eam.fs`

Role: Native single-species EAM/Finnis–Sinclair dataset: embedding array of 13 values that encodes the greeting; uncalibrated didactic numeric fixture, distinct from the fixed-width .for record.

Type: **adapted**. Starting model: examples/#214 Formatted/hello.for; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
original EAM/FS reader (LAMMPS pair_style eam/fs or ASE EAM): load hello.eam.fs and check the 13 embedding tabulations against the code points of the greeting.
```

Expected result: Reader accepts header, arrays F(rho), rho(r) and r*phi(r); the 13 F samples encode Hello, World!.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://github.com/github-linguist/linguist/tree/main/samples/Formatted](https://github.com/github-linguist/linguist/tree/main/samples/Formatted)
- [https://numpy.org/doc/stable/reference/generated/numpy.genfromtxt.html](https://numpy.org/doc/stable/reference/generated/numpy.genfromtxt.html)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://docs.lammps.org/pair_eam.html](https://docs.lammps.org/pair_eam.html)
