# #094 CODEOWNERS

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with GitHub's own check of CODEOWNERS files.

## Official run on December 24, 2026

GitHub created this file format and reads it itself. An unchanged copy was placed at .github/CODEOWNERS on a temporary branch, and GitHub was asked for the errors it found there:

```text
$ gh api "repos/<owner>/<repository>/codeowners/errors?ref=<commit>"
errors: 0
```

In a copy without the @ sign GitHub reported one error: Invalid owner on line 2. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738506802) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limits:

- The sample was changed on this day. It named an invented e-mail address before, and GitHub reports that as an invalid owner. It now names the account that owns this repository.
- The answer of GitHub is about the whole file and does not say which path belongs to whom. The independent parser codeowners 0.9.0 checked that part: /hello.txt belongs to @amrierscuo, and other.txt to nobody.
- The corpus has no .github/CODEOWNERS of its own, so nobody is asked for a review.

## Reference run on November 18, 2026 (unofficial, not counted)

codeowners 0.9.0, an independent parser, read the earlier version of this file, which named an invented e-mail address.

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
