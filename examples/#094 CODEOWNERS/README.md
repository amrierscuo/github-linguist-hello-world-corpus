# #094 CODEOWNERS

## Verified on November 18, 2026

The original local ownership matcher applied the exact repository path rule and found the illustrative email for hello.txt. The unmatched path returned no owners. The example uses a deliberately illustrative address.

Run `python verify.py with codeowners==0.9.0`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_wave736_main.json).

[Earlier evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Associate in an example CODEOWNERS the path /hello.txt with the owner hello@example.invalid, and check the match with a local parser.

## Toolchain

Python 3.13.9; codeowners 0.9.0 community parser

## Commands and procedure

From this folder:

```sh
python -m pip install -r requirements.txt
python verify.py
```

The local parser reads the syntax and applies the path rule.
The address remains illustrative and does not match a GitHub account. This file is
in the individual sample, not in .github/CODEOWNERS: it does not assign reviewers
to the corpus repository.

## Expected result

Local parser: hello.txt -> EMAIL hello@example.invalid, other.txt -> no owner. GitHub resolution would require a real eligible account.

## Status

syntax verified; behavioral verification pending.

Illustrative email on the reserved domain example.invalid; it does not indicate a real user and does not produce review requests. Do not use this file as an actual CODEOWNERS of the public repository.

Actual verification of 2026-10-08T11:33:36.889535+00:00 on Windows x64: [log](verification/result.json).
The log includes the SHA-256 hashes of the source and the checkers, versions, commands, exit codes, stdout, stderr and test limits.

Remaining requirements:
- GitHub eligibility and review assignment not verifiable with an illustrative address.

## Primary sources

- [https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners)
- [https://github.com/sbdchd/codeowners](https://github.com/sbdchd/codeowners)

</details>
