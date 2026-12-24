# #069 Blade

## Verified on November 18, 2026

The package’s native template renderer evaluated the original template and the exact tracked verifier produced the expected HTML paragraph.

Run `php verify.php (placed in the root of the versioned application scaffold)`.

[Commands, toolchain, output and SHA-256](verification/native_20261118_main.json).

<details>
<summary>Earlier instructions and evidence</summary>

Canonical entry from the corpus's `reference/languages.yml`. The reference and its order remain unchanged. The source was written for this example.

## Goal

Render a Blade template with audience = World and get the Hello, World! paragraph.

The fixture loads the autoloader and bootstrap/app.php, starts the console kernel, and calls the framework's Blade::render engine. Interpolation uses native HTML escaping. Checking the output does not substitute for the Blade parser.

## Toolchain and reproduction

Laravel 12.x with compatible PHP and a configured application; actual version to be recorded

Command from the example folder, with the toolchain indicated available in the PATH. Run the build in a temporary copy to keep the generated files out of the corpus.

```text
Copy hello.blade.php and verify.php into the root of a configured Laravel app, then: php verify.php
```

## Expected result and status

exact stdout <p>Hello, World!</p> followed by newline; exit 0.

Artifact created: yes. syntax verified: no. behavior verified: no.

The source is documented; no native parser or runtime has been performed for this item.

Commitments: PHP and a complete Laravel application are not prepared in this environment; the Blade engine has not been executed.

## Primary sources

- https://laravel.com/docs/12.x/blade

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.blade` | [hello.blade](variants/ext-blade-2e626c616465/hello.blade) created; verification pending |
| `.blade.php` | [hello.blade.php](hello.blade.php) Syntax and behavior verified |

</details>
