# #103 Caddyfile

Serve a local HTTP 200 response whose body is exactly Hello, World!.

Canonical type: `data`; `language_id`: `615465151`.

Suggested toolchain: Caddy 2.x. The actual version tried, when available, is in the log.

From the example folder, depending on the PATH:

```sh
caddy validate --config Caddyfile --adapter caddyfile
caddy run --config Caddyfile --adapter caddyfile
```

Expected result: GET http://127.0.0.1:18763/ returns status 200 and the 13 bytes `Hello, World!`.

The address is loopback and HTTP only; it does not require DNS or certificates. Stop the process with Ctrl+C after the request; the automatic verification starts and terminates its own process.

Recorded status: syntax verified; behavior verified. Tried toolchain: Caddy 2.11.7 windows/amd64. See [log](verification/verification.log).

Primary sources or original references of the project:

- [Caddy — respond directive](https://caddyserver.com/docs/caddyfile/directives/respond)
- [Caddy — command line](https://caddyserver.com/docs/command-line)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.caddyfile` | [hello.caddyfile](variants/ext-caddyfile-2e636164647966696c65/hello.caddyfile) created; verification pending |
