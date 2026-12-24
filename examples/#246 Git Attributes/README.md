# #246 Git Attributes

Apply Git attributes to the Hello, World! file: text with LF newline and metadata corpus-greeting=hello-world.

## Toolchain

git version 2.51.0.windows.1

## Commands and procedure

python verify.py 246 /path/to/new-temporary-repo git

## Expected result

check-attr returns text=set, eol=lf, corpus-greeting=hello-world; Git index contains Hello, World! with LF.

## Status

syntax and behavior verified.

The greeting is in the hello.txt file. The custom attribute has a value without spaces that is valid for the .gitattributes format. The fixture creates a separate repository and disables reading/modifying the global configuration.

Actual verification of 2026-10-08T12:15:29.811553+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://git-scm.com/docs/gitattributes](https://git-scm.com/docs/gitattributes)
- [https://git-scm.com/docs/git-check-attr](https://git-scm.com/docs/git-check-attr)
