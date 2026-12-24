# #421 Mathematical Programming System

Read an MPS model and solve 13 variables fixed to the ASCII codes of the greeting.

Canonical type `programming`, language_id `429002699`.

Suggested toolchain: Python 3.13, original highspy/HiGHS solver.

From the example directory:

```sh
python verify.py
```

Expected result: model accepted, optimal solution and ASCII vector Hello, World!.

The file is a simple mathematical problem with FX bounds; the greeting is decoded from the solver's solution, not read from a comment.

Recorded status: syntax verified; behavior verified. Toolchain: Python 3.13.9 + HiGHS/highspy 1.15.1. [Log](verification/result.json).

Sources:

- [HiGHS — model and solver](https://highs.dev/)
- [MPS — IBM CPLEX format](https://www.ibm.com/docs/en/icos/22.1.2?topic=standard-records-in-mps-format)

Install the dependencies in a separate directory:

```sh
python -m pip install highspy==1.15.1
```

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mps` | [hello.mps](hello.mps) verified |
