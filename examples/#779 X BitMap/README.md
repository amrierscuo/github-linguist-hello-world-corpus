# #779 X BitMap

## Verification status

Syntax and behavior: **verified** on December 24, 2026 with X.Org bmtoa.

## Official run on December 24, 2026

The format belongs to the X Window System. X.Org's bmtoa printed the unchanged image as text, one sign for each pixel, and its 104 pixels give the 13 characters of the greeting:

```text
$ bmtoa hello.xbm
---#--#-#-#--##---##-##---##-##-####-##---##-#-------#--###-#-#-####-##--#--###---##-##---#--##-#----#--
```

A copy with a misspelled width line was refused: unable to read bitmap. Complete record: [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726783156) and [commands, output and SHA-256](verification/native_20261224_official.json).

Limit:

- The pixels are the character codes of the greeting, not drawn letters. The [check script](../../tools/official/779.sh) turned them back into text.

## Reference run on October 8, 2026 (unofficial, not counted)

Pillow 12.0.0, an independent image library, read the same pixels. [Evidence](verification/native.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry `X BitMap`, type `data`, language_id `782911107`.

Original 104×1 pixel XBM image: the bits of the row encode the 13 ASCII bytes of `Hello, World!`, in the LSB order required by the X bitmap format.

## Toolchain and reproduction

Pillow / Python 3.13.9, 12.0.0. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Python 3.13.9 and Pillow 12.0.0 in an isolated environment.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python verify.py
```

Expected result: 104×1 XBM image loaded, payload Hello, World! and PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

Pillow really interprets XBM and loads the image. The driver reassembles the bytes from the loaded pixels and checks the payload. The goal is a binary encoding in pixels, not the graphic rendering of visible letters.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://pillow.readthedocs.io/en/stable/handbook/image-file-formats.html#xbm](https://pillow.readthedocs.io/en/stable/handbook/image-file-formats.html#xbm)
- [https://www.x.org/releases/current/doc/libX11/libX11/libX11.html](https://www.x.org/releases/current/doc/libX11/libX11/libX11.html)

</details>

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.xbm` | [hello.xbm](hello.xbm) verified |
