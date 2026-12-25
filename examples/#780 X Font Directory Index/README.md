# #780 X Font Directory Index

Canonical entry `X Font Directory Index`, type `data`, language_id `208700028`.

Original X Font Directory index for a minimal BDF font, with alias `Hello, World!` and a FAMILY_NAME property containing the greeting.

## Toolchain and reproduction

mkfontdir / Xvfb / xlsfonts, 7.7+6build2; 1:7.7+6build3; 2:21.1.12-1ubuntu1.6. Test environment: **Windows x64, Ubuntu 24.04 WSL2 for Linux tools**.

Linux: xfonts-utils 1:7.7+6build3, x11-utils 7.7+6build2, Xvfb 2:21.1.12-1ubuntu1.6 and Python 3.12. The fallback font path /usr/share/fonts/X11/misc is needed. The driver copies font and alias into the external output directory; Xvfb is started without TCP and terminated at the end.

Command/procedure from the directory of the example, unless explicitly indicated otherwise:

```text
python3 verify.py <external-font-output-directory>
```

Expected result: Generated index equal to fonts.dir, alias Hello, World! resolved by Xvfb and PASS.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

mkfontdir generates fonts.dir, which is compared with the original index. A real Xvfb loads that font path; xlsfonts resolves the alias and reads the data from the server. The font has a single space glyph: the declared behavior covers index, alias and properties, not the drawing of the greeting letters.

Remaining requirements:

No residual requirement for the stated scope.

Actual log: [native.json](verification/native.json), with commands, versions, exit codes,
stdout/stderr and SHA-256 of artifacts. `path_normalization` describes the
local path substitutions; `<corpus>` identifies the final sources verified
first in staging. Tool availability checks alone do not establish parsing or execution.
Dependencies and build outputs stay in the working directory.

## Primary sources

- [https://www.x.org/docs/man/man.pdf](https://www.x.org/docs/man/man.pdf)
- [https://xorg.freedesktop.org/archive/X11R6.9.0/doc/PDF/fonts.pdf](https://xorg.freedesktop.org/archive/X11R6.9.0/doc/PDF/fonts.pdf)
