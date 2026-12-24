# #832 templ

Generate Go from templ and render the original component.

## Toolchain

v0.3.1070; go version go1.27.1 windows/amd64

## Procedure

templ generate; go mod tidy; go mod verify; go run .

## Expected result

The rendered HTML contains <h1> Hello, World! </h1>.

## Status

syntax and behavior verified.

Original templ CLI/generator and runtime; name is passed as a parameter. Generated Go and binaries remain in work, go.sum comes from the real resolution.

Real check 2026-10-08T13:49:00.064965+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://templ.guide/quick-start/creating-a-simple-templ-component/](https://templ.guide/quick-start/creating-a-simple-templ-component/)
- [https://github.com/a-h/templ/releases/tag/v0.3.1070](https://github.com/a-h/templ/releases/tag/v0.3.1070)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.templ` | [hello.templ](hello.templ) verified |
