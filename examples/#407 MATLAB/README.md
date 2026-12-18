# #407 MATLAB

## Verification status

Syntax and behavior: **pending**. MATLAB, the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The GNU Octave 8.4.0 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Reference run on November 18, 2026 (unofficial, not counted)

GNU Octave executed the original MATLAB-compatible disp script and printed the exact greeting.

Run `octave-cli --no-init-file --no-site-file --no-history --quiet hello.m`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Run a MATLAB script that prints Hello, World!.

Canonical type `programming`, language_id `225`.

Toolchain provided: MATLAB or GNU Octave for this compatible subset.

From the example directory:

```sh
octave --no-gui --quiet hello.m
```

Expected result: stdout Hello, World! and LF.

Any Octave test will be indicated as Octave compatibility; no test is given to MATLAB runtime without having performed it.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet performed: syntax and behavior remain pending.

Sources:

- [MathWorks — disp](https://www.mathworks.com/help/matlab/ref/disp.html)
- [GNU Octave — manuale](https://docs.octave.org/latest/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.matlab` | [hello.matlab](variants/matlab-67b3d23b/hello.matlab) created; verification pending |
| `.m` | [hello.m](hello.m) created; verification pending (unofficial reference run only) |

</details>
