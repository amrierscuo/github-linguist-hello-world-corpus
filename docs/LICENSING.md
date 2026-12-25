# License scope and third-party material

The root [MIT license](../LICENSE) applies to original code, examples, tools and documentation created for this project. It does not relicense imported material or grant trademark rights.

Imported files, adaptations and their notices retain their own conditions. Preserve each example's attribution and any LICENSE or NOTICE file when reusing it. Where an example contains third-party material, consult its README and provenance before reuse; the project MIT license grants no additional rights to that material.

- The frozen GitHub Linguist reference retains [GitHub Linguist's MIT license](../LICENSES/GitHub-Linguist-MIT.txt).
- The JetBrains MPS and Unity adaptations, the Apache OpenOffice VB6 designer (`.Dsr` variant of Visual Basic 6.0) and the ParseSocket Real Studio files (`.rbres` and `.rbuistate` variants of REALbasic) preserve their upstream Apache-2.0 or MIT licenses and notices in their example folders.
- Official logos and marks are excluded from the project MIT license. Only the 16 original logos documented in [the dashboard attribution page](../site/attributions.html) are included in the public dashboard. Each keeps its documented license or usage policy, source, attribution and display conditions. No unapproved research logo or Windows folder icon is included.
- Screenshots are excluded from the project MIT license. The dashboard includes only the images in the [screenshots section of the attribution page](../site/attributions.html#screenshots), each with its caption, terms and required notices. The evidence images in the example folders document the recorded tests. The programs, interfaces and names they show belong to their owners, and this project grants no rights to them. An evidence image stays out of the repository, and its result is recorded as text, in three cases: the maker of the program asks for permission first; the program's terms list the allowed uses and images are not among them; or the image is cropped or shows third-party material and the maker does not allow that. Where a published rule does not settle the question, the image stays out too.
- The dashboard uses the Times New Roman of the reader's device and does not include it. Its fallback, the Tinos webfont, retains its SIL Open Font License 1.1 and copyright notice in [Tinos-OFL.txt](../site/fonts/Tinos-OFL.txt). The Tinos files are unmodified and are not relicensed by the project MIT license.
- The textures of the dashboard come from Poly Haven and ambientCG, which publish them under CC0 1.0. They were recolored and scaled down, as the [textures entry](../site/attributions.html#textures) of the attribution page explains.
- Lenis 1.3.26 retains its upstream [MIT license and copyright notice](../site/vendor/Lenis-MIT.txt). The dashboard attribution page and [asset source manifest](../site/asset-sources.json) record the original sources, pinned versions and SHA-256 values for the font, texture and motion assets. The manifest also lists the evidence file and the hash of each screenshot.

The project is independent of GitHub and the language authors. Names and marks identify the relevant technologies and do not imply endorsement.

## Reproducibility

The repository freezes its reference bytes, numbered examples, recorded commands, outputs and hashes. The local audits check recorded integrity; they do not certify that all examples run on every platform or rerun every native toolchain. Pending checks remain explicit in the trackers.

GitHub Pages deploys the committed `site/` directory through [.github/workflows/pages.yml](../.github/workflows/pages.yml). No toolchain download, corpus execution, tracking service or external font is needed to serve the dashboard.
