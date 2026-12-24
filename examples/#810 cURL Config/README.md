# #810 cURL Config

Read .curlrc and consume the greeting of the header via loopback HTTP.

## Toolchain

curl 8.21.0 (Windows) libcurl/8.21.0 Schannel zlib/1.3.2 WinIDN WinLDAP; CPython3.13.9

## Procedure

python verify.py <curl-executable>

## Expected result

Hello, World!

## Status

syntax and behavior verified.

The server response comes from the received header: an actual test of the configuration options. Ephemeral loopback port, no external request.

Real check 2026-10-08T13:38:35.028326+00:00: [log](verification/result.json).
The log includes SHA-256 of sources/checker, versions, commands, exit codes, stdout/stderr and the scope of the check.

## Primary sources

- [https://curl.se/docs/manpage.html#-K](https://curl.se/docs/manpage.html#-K)
