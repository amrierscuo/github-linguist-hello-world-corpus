# #259 Go Module

Define an original Go module that requires x/text and performs its title conversion of the greeting.

## Toolchain

go version go1.27.1 windows/amd64

## Commands and procedure

go mod tidy; go mod verify; go run .

## Expected result

Module graph resolved without errors; dependency authenticated; Hello, World! result.

## Status

syntax and behavior verified.

The module directive uses example.invalid, an illustrative namespace. The x/text version is pinned; the final go.mod and go.sum are those from the real commands. No module is published.

Actual verification of 2026-10-08T12:16:15.324157+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://go.dev/ref/mod#go-mod-file](https://go.dev/ref/mod#go-mod-file)
- [https://go.dev/ref/mod#go-mod-tidy](https://go.dev/ref/mod#go-mod-tidy)
- [https://pkg.go.dev/golang.org/x/text/cases](https://pkg.go.dev/golang.org/x/text/cases)
