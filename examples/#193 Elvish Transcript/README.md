# #193 Elvish Transcript

Represent an Elvish Transcript session with an echo command and its expected result.

Canonical type `programming`, language_id `452025714`.

Suggested toolchain: original Go parser src.elv.sh / pkg/transcript and Elvish 0.21.0 runtime.

From the example directory:

```sh
go mod tidy
go run verify.go [path to the elvish binary]
```

Expected result: one interaction, echo code for the greeting and output `Hello, World!` followed by LF.

The canonical reference does not list extensions for this item; .elvts is the extension of the format in the original manuals. A transcript should not be passed directly to the interpreter as if it were a normal .elv.

Recorded status: syntax verified; behavior verified. Toolchain: Go 1.27.1 + src.elv.sh/pkg/transcript v0.21.0 + Elvish 0.21.0. See [log](verification/verification.log).

Sources for the language/format and original implementations:

- [Elvish — transcript format and parser](https://pkg.go.dev/src.elv.sh/pkg/transcript)
- [Elvish — original transcript tests](https://github.com/elves/elvish/blob/main/docs/testing.md)
