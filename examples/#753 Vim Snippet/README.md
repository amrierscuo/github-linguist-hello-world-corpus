# #753 Vim Snippet

## Verified on November 18, 2026

The real Vim and UltiSnips runtime expanded the unchanged snippet into the exact greeting.

Run `vim -Nu NONE -n -es -S expand.vim`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

## Screenshot

![Screenshot of the Vim Snippet sample](verification/screenshot_20261224.png)

Complete window of gVim 9.1 with UltiSnips 3.2, with its toolbar and scroll bars hidden and its text size set to 15. The snippet is above, and the text that it wrote is below. The recorded test ran the same versions without a window.

Vim, by Bram Moolenaar and the Vim contributors, Vim License. UltiSnips, by SirVer and contributors, GNU GPL 3.0. The image is excluded from the project's MIT License. [Vim License](../../site/screenshots/licenses/Vim-License.txt), [GNU GPL 3.0](../../site/screenshots/licenses/GPL-3.0.txt), [Vim](https://www.vim.org/), [Source of UltiSnips 3.2](https://github.com/SirVer/ultisnips/tree/3.2).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/753.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51675652913/job/159738507731), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Expand an UltiSnips snippet to get the greeting.

Canonical type `markup`, language_id `81265970`.

Suggested toolchain: Vim with original UltiSnips.

From the example directory:

```sh
Load hello.snippets as filetype fixture; type hello and trigger the expansion.
```

Expected result: buffer contains Hello, World!.

Verification requires loader and expander, not a parser invented for these three lines.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [UltiSnips](https://github.com/SirVer/ultisnips/blob/master/doc/UltiSnips.txt)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.snip` | [hello.snip](variants/snip-4fb5d1ae/hello.snip) created; verification pending |
| `.snippet` | [hello.snippet](variants/snippet-29acba5e/hello.snippet) created; verification pending |
| `.snippets` | [hello.snippets](hello.snippets) Syntax and behavior verified |

</details>
