# #407 MATLAB

## Verified on December 18, 2026 with MATLAB R2026b

MATLAB R2026b Update 3 (26.2.0.3476561) ran the unchanged `hello.m` on a GitHub-hosted Ubuntu 24.04 runner; it printed Hello, World! and a newline. MATLAB was installed with MathWorks' setup-matlab action and run with its run-command action. MATLAB R2023b Update 11 and R2021a Update 8 printed the same. [Workflow run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50381851932) from [verify-official.yml](../../.github/workflows/verify-official.yml). [Evidence](verification/native_20261218_matlab.json).

## Earlier run on November 18, 2026 (GNU Octave 8.4.0, unofficial, superseded)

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

Any Octave test will be indicated as Octave compatibility; no test is attributed to the MATLAB runtime without having performed it.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [MathWorks — disp](https://www.mathworks.com/help/matlab/ref/disp.html)
- [GNU Octave — manual](https://docs.octave.org/latest/)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.matlab` | [hello.matlab](variants/matlab-67b3d23b/hello.matlab) created; verification pending |
| `.m` | [hello.m](hello.m) Syntax and behavior verified |

</details>
