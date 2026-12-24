# #824 mupad

## Verified on December 18, 2026 with MuPAD 23.2.0 (MATLAB R2023b)

The MuPAD kernel of MATLAB R2023b's Symbolic Math Toolbox (MuPAD version 23.2.0) ran the unchanged `hello.mu` on a GitHub-hosted Ubuntu 24.04 runner. A MATLAB session, licensed through MathWorks' run-command action, started the kernel (`mupkern`) in its terminal mode and gave it `read("hello.mu"):` and `quit`. MuPAD printed `"Hello, World!"`, with the double quotes it uses when it prints a string, and exited with code 0. MATLAB R2021a (MuPAD 8.7.0) printed the same. In both releases `read(symengine, 'hello.mu')` read the file without error, and a copy without its closing parenthesis was rejected with "Invalid input. Expected ')'." MATLAB R2026b no longer runs MuPAD files: it has no MuPAD kernel program and no `read(symengine, …)`. [Workflow run](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/50385797457) from [verify-official.yml](../../.github/workflows/verify-official.yml). [Evidence](verification/native_20261218_mupad.json).

## Earlier run on November 19, 2026 (Giac 1.9.0 in MuPAD mode, unofficial, superseded)

The compatible Giac runtime executed the unchanged MuPAD program bytes after selecting its MuPAD compatibility mode, and the print call emitted the exact greeting.

Run `{ printf "xcas_mode(2);\n"; cat hello.mu; } | icas`.

[Commands, toolchain, output and SHA-256](verification/native_20261119_wave756_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Evaluate a legacy MuPAD program.

## Toolchain

MuPAD symbolic runtime

## Procedure

Load/run hello.mu in MuPAD and record the string representation.

## Expected result

MuPAD print shows the Hello, World! string value, possibly enclosed in quotes.

## Status

Syntax and behavior verification pending.



Remaining requirements:
- MuPAD legacy runtime unavailable; compatibility of the version to be recorded.

## Primary sources

- [https://www.mathworks.com/help/symbolic/mupad.html](https://www.mathworks.com/help/symbolic/mupad.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.mu` | [hello.mu](hello.mu) Syntax and behavior verified |

</details>
