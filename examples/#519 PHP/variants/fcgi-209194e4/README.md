# 0519: PHP: `.fcgi`

Role: PHP CGI/FastCGI entrypoint with shebang, not an invented daemon.

Origin: Original source written for the specific role of the variant, using the cited documentation.

Required toolchain: PHP 8.3.6 native Ubuntu CLI. The exact toolchain version for this variant was not verified in this batch.

Proposed verification procedure, not performed, from the variant directory:

```text
php-cgi -l hello.fcgi; local PHP-CGI FastCGI host with test loopback request
```

Expected result: text/plain header and body Hello, World!

Individual status: artifact created `true`, syntax verified `false`, behavior verified `false`. Greeting data or configuration alone does not establish execution.

Blockers:

- The variant has not been tested again with the original parser/compiler/runtime; the verifications of the main source are not inherited.

SHA-256 of variant files:

- `hello.fcgi`: `c6a4b920b54e61085a64bd51bd914fd3fd659b3779ae490b667342d3ff2a344f`

Primary sources:

- https://www.php.net/manual/en/install.fpm.php
- https://www.php.net/manual/en/function.echo.php
