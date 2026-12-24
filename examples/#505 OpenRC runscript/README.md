# #505 OpenRC runscript

## Latest recorded verification

**Syntax and behavior verified** on November 4, 2026.

Native OpenRC start invoked the original script and ebegin emitted its greeting. Only a disposable Alpine fixture was modified; no host service was started.

[Native commands, versions, outputs and SHA-256](verification/native_20261104_followup_main.json). [Earlier evidence](verification/result.json).

<details>
<summary>Original instructions and earlier status</summary>

Run an OpenRC script that starts a demonstration service and shows the greeting.

Canonical type `programming`, language_id `265`.

Suggested toolchain: OpenRC openrc-run; sh for the initial grammar check.

From the example directory:

```sh
sh -n hello
openrc-run hello start
```

Expected result: valid shell syntax; demonstration startup with message Hello, World!.

The script remains in the corpus and is not installed in /etc/init.d. sh -n does not test the OpenRC functions.

Registered state: syntax verified; behavioral verification pending. Toolchain: Ubuntu POSIX sh syntax only. [Log](verification/result.json). POSIX shell syntax verified; openrc-run not executed. OpenRC semantics and functions pending.

Sources:

- [OpenRC service scripts](https://github.com/OpenRC/openrc/blob/master/service-script-guide.md)

</details>
