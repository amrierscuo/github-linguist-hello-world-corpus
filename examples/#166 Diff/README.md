# #166 Diff

## Latest recorded verification

Latest extension checks:
- `.patch`: GNU patch accepted the exact variant in a dry run, then applied it only to the copied original before fixture. The result is byte-identical to the original after fixture, exactly Hello, World! plus LF. [Evidence](verification/native_20261105_batch_2e7061746368.json).

Apply a unified diff patch that turns Hello into Hello, World!.

## Toolchain

GNU patch 2.7.6; diff (GNU diffutils) 3.10

## Commands and procedure

diff -u --label a/hello.txt before/hello.txt --label b/hello.txt after/hello.txt; copy before/hello.txt into build/hello.txt; from build: patch --batch -p1 -i ../hello.diff

## Expected result

diff exit 1 because there are differences; patch exit 0; resulting file equal to after/hello.txt.

## Status

syntax and behavior verified.

The included patch is compared byte for byte with GNU diff. patch applies it in a temporary directory; the greeting in the resulting file is verified. Exit 1 from diff is the correct code for differing files.

Actual verification of 2026-10-08T11:56:12.780978+00:00 on WSL Ubuntu 24.04.3 x86_64: [log](verification/result.json).
Hashes of sources/checker, actual versions and commands, exit codes, stdout/stderr and test limits are in the log.

## Primary sources and format reference

- [https://www.gnu.org/software/diffutils/manual/html_node/Unified-Format.html](https://www.gnu.org/software/diffutils/manual/html_node/Unified-Format.html)
- [https://www.gnu.org/software/diffutils/manual/html_node/Invoking-patch.html](https://www.gnu.org/software/diffutils/manual/html_node/Invoking-patch.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.diff` | [hello.diff](hello.diff) verified |
| `.patch` | [hello.patch](variants/ext-patch-2e7061746368/hello.patch) syntax and behavior verified |