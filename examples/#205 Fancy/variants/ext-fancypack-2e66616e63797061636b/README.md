# 0205 Fancy: variant `.fancypack`

Role: Fancy Package Specification descriptor with include_files and metadata, adapted from the package manager's original implementation; no dependencies to install.

Type: **adapted**. Starting model: examples/#205 Fancy/hello.fy; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
original Fancy: File eval: "hello.fancypack"; compare description and include_files of the Specification; run greeting.fy separately.
```

Expected result: Descriptor returns a Specification with description Hello, World! and include_files greeting.fy; companion prints the greeting.

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://github.com/bakkdoor/fancy](https://github.com/bakkdoor/fancy)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://github.com/bakkdoor/fancy/blob/master/lib/package/specification.fy](https://github.com/bakkdoor/fancy/blob/master/lib/package/specification.fy)
- [https://github.com/bakkdoor/fancy/blob/master/lib/package/dependency_installer.fy](https://github.com/bakkdoor/fancy/blob/master/lib/package/dependency_installer.fy)
