# #249 Git Revision List

Ignore with git blame a real cosmetic revision that adds the space in Hello, World!.

## Toolchain

git version 2.51.0.windows.1

## Commands and procedure

python verify.py 249 /path/to/new-temporary-repo git

## Expected result

Without ignore: line attributed to the formatting commit; with the list: attributed to the previous commit; final text Hello, World!.

## Status

syntax and behavior verified.

The list contains the real object ID of the second commit of the repeatable fixture, not an invented hash. verify.py recreates the commits with deterministic identities/dates and compares the recorded value. The ID relates to this temporary repository and not the future history of the public corpus.

Actual verification of 2026-10-08T12:15:32.429631+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://git-scm.com/docs/git-blame#Documentation/git-blame.txt---ignore-revs-fileltfilegt](https://git-scm.com/docs/git-blame#Documentation/git-blame.txt---ignore-revs-fileltfilegt)
