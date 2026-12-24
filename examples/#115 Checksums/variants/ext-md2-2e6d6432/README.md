# 0115 Checksums: variant `.md2`

Role: MD2 checksum manifest with the real digest of the bytes of the original fixture; .sha2 explicitly selects SHA-256 and .sha3 explicitly selects SHA3-256.

Type: **adapted**. Starting model: examples/#115 Checksums/SHA256SUMS; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
MD2 checker compatible with the GNU checksum format: verify hello.md2.
```

Expected result: Digest of the payload matching; greeting.txt OK.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://www.gnu.org/software/coreutils/manual/coreutils.html#sha2-utilities](https://www.gnu.org/software/coreutils/manual/coreutils.html#sha2-utilities)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://github.com/rhash/RHash](https://github.com/rhash/RHash)
- [https://www.pycryptodome.org/src/hash/md2](https://www.pycryptodome.org/src/hash/md2)
