# #032 Antlers

## Verified on November 18, 2026

The package’s native template renderer evaluated the original template and the exact tracked verifier produced the expected HTML paragraph.

Run `php verify.php (placed in the root of the versioned application scaffold)`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

`hello.antlers.html` uses the Antlers variable `audience`. The expected result is `<p>Hello, World!</p>` followed by a newline.

Expected prerequisites: a working Statamic 6.x application with Composer, PHP 8.3 or later, and the extensions listed in the documentation. Actual versions have not been recorded because this environment has not been set up or run.

To check, copy `hello.antlers.html` and `verify.php` into the **root of a temporary copy of the Statamic site**, next to `vendor/` and `bootstrap/`. The bootstrap in `verify.php` deliberately refers to this application structure.

```sh
php verify.php
```

The helper loads the site, invokes `Statamic\Facades\Antlers::parse` with `audience=World` and compares the entire output with the expected result. syntax and behavior remain pending: the comparison with the documentation and the presence of the helper do not count as a test of the engine.

Toolchain: **Target Statamic 6.x in a configured Laravel application; PHP >=8.3 and Composer; no version executed**.

Status: **Syntax and semantics pending.**

Residual requirement: a Statamic application and PHP/Composer environment, with dependencies not set up; the Antlers parser was not run.

Primary sources:

- [Official documentation / source 1](https://statamic.dev/frontend/antlers)
- [Official documentation / source 2](https://statamic.dev/getting-started/requirements)
- [Official documentation / source 3](https://github.com/statamic/cms/discussions/8696)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.antlers.html` | [hello.antlers.html](hello.antlers.html) Syntax and behavior verified |
| `.antlers.php` | [hello.antlers.php](variants/ext-antlers-php-2e616e746c6572732e706870/hello.antlers.php) created; verification pending |
| `.antlers.xml` | [hello.antlers.xml](variants/ext-antlers-xml-2e616e746c6572732e786d6c/hello.antlers.xml) created; verification pending |

</details>
