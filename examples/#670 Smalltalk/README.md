# #670 Smalltalk

## Verified on November 18, 2026

GNU Smalltalk evaluated the original Transcript message sequence in its genuine image and printed the greeting.

Run `gst -I <GNU image> -q hello.st`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

## Screenshot

![Screenshot of the Smalltalk sample](verification/screenshot_20261224.png)

Transcript pane of VisualGST, the graphical browser of GNU Smalltalk 3.2.5, after it ran the sample. The rest of the window was left out. The recorded test ran the same version without this browser.

VisualGST, © Free Software Foundation, Inc. and contributors, GNU GPL 2.0 or later. The image is under the same license. Close symbol: GTK and its icons, by the GNOME Project (www.gnome.org), GNU LGPL. The image is excluded from the project's MIT License. [GNU GPL 2.0](../../site/screenshots/licenses/GPL-2.0.txt), [GNU LGPL 2.1](../../site/screenshots/licenses/LGPL-2.1.txt), [Source of GNU Smalltalk 3.2.5](https://github.com/gnu-smalltalk/smalltalk/tree/3.2.5), [GNOME Project](https://www.gnome.org/).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/670.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51679504070/job/159751247945), [record with versions and SHA-256](verification/screenshot_20261224.json).

<details>
<summary>Earlier instructions and evidence</summary>

Run Smalltalk and write the greeting to the Transcript.

Canonical type `programming`, language_id `352`.

Suggested toolchain: GNU Smalltalk.

From the example directory:

```sh
gst hello.st
```

Expected result: Transcript receives Hello, World! followed by a newline.

The chosen dialect is GNU Smalltalk and running it requires that runtime.

Initial state: created; syntax and behavioral verification pending. Toolchain not yet run: syntax and behavior remain pending.

Sources:

- [GNU Smalltalk](https://www.gnu.org/software/smalltalk/manual/html_node/Hello-world.html)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.st` | [hello.st](hello.st) Syntax and behavior verified |
| `.cs` | [hello.cs](variants/cs-a9f0f152/hello.cs) created; verification pending |

</details>
