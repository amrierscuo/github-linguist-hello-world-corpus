# #072 Blueprint

Canonical entry `Blueprint`, type `markup`, language_id `765545512`.

Compile a GTK 4 Blueprint that describes a GtkLabel with text Hello, World!.

## Toolchain and reproduction

GNOME Blueprint compiler source snapshot; GTK 4.14.5; PyGObject 3.48.2; Python 3.12.3.

Blueprint compiler, Python/PyGObject and GTK4 with transitive typelibs; a graphical session or virtual display for Gtk.init. In the test, GI_TYPELIB_PATH and LD_LIBRARY_PATH point to a locally extracted Ubuntu prefix.

Commands from the directory of the example; `<output>` indicates a temporary directory external to the corpus.

```text
blueprint-compiler compile --output <output>/hello.ui hello.blp
Python/PyGObject: Gtk.init(); b = Gtk.Builder.new_from_file("<output>/hello.ui"); widget = b.get_object("greeting"); assert isinstance(widget, Gtk.Label); assert widget.get_label() == "Hello, World!"
```

Expected result: Compiler exit 0; GTK4 GtkBuilder creates a GtkLabel with get_label() exactly Hello, World!.

## Status and evidence

Artifact **created**; syntax **verified**; behavior **verified**.

The GNOME compiler resolves GTK4 types and produces GtkBuilder XML. The semantic check instantiates the result with Gtk.Builder, checks that greeting is a Gtk.Label and reads its label property: Hello, World!. No window is displayed. The GTK4 runtime, typelib and dependencies were extracted into work, with a WSLg display available.

Real test: [finish.json](verification/finish.json), with UTC, commands, versions, exit code, stdout/stderr and SHA-256 of sources.

## Screenshot

![Screenshot of the Blueprint sample](verification/screenshot_20261224.png)

Complete content of a window with the label of the sample, made with the Blueprint compiler 0.12.0 and GTK 4.14.5 and shown at double size. The window comes from a small host program, not from the sample. The recorded test used a source snapshot of the compiler and opened no window.

GTK, by the GTK team and contributors, GNU LGPL 2.1 or later. The image is under the same license. The text of the label is this project's own. The Blueprint compiler is by James Westman, GNU LGPL 3.0 or later. The image is excluded from the project's MIT License. [GNU LGPL 2.1](../../site/screenshots/licenses/LGPL-2.1.txt), [Blueprint compiler](https://gitlab.gnome.org/GNOME/blueprint-compiler), [Source of GTK 4.14.5](https://gitlab.gnome.org/GNOME/gtk/-/tree/4.14.5).

Taken on December 24, 2026 on a GitHub-hosted Ubuntu 24.04 runner: [script](../../tools/screenshots/072.sh), [GitHub Actions job](https://github.com/amrierscuo/github-linguist-hello-world-corpus/actions/runs/51672094366/job/159726784014), [record with versions and SHA-256](verification/screenshot_20261224.json).

## Primary sources

- https://gnome.pages.gitlab.gnome.org/blueprint-compiler/
- https://gitlab.gnome.org/GNOME/blueprint-compiler

## Extension coverage

Suffix checks are recorded separately.

| Extension | File and status |
| --- | --- |
| `.blp` | [hello.blp](hello.blp) syntax and behavior verified |
