# 0032 Antlers: variant `.antlers.php`

Role: Antlers view with PHP content, requires PHP parsing explicitly enabled in Statamic.

Type: **adapted**. Starting model: examples/#032 Antlers/hello.antlers.html; adapted/original content for this suffix.

Original variant adapted to the role of the suffix; the existing main files are not modified. No verification is inherited from the model.

## Verification command or procedure

From the variant directory, except for explicit references to the model. `<output>`
indicates an external temporary directory; dependencies and compiled products are not
part of the deliverable.

```text
Statamic: render hello.antlers.php as an Antlers view in the compatible profile, with greeting = "Hello, World!"; compare the output.
```

Expected result: Hello, World!

## Status

Artifact: **created**.
syntax: **not verified**. behavior: **not verified**.
No positive flag is inherited from the main sample or another suffix.
Checking only the bytes or metadata does not establish parsing or execution.

Remaining requirements:
- The variant has not yet been checked with the native toolchain indicated.

## Primary sources

- [https://statamic.dev/frontend/antlers](https://statamic.dev/frontend/antlers)
- [https://statamic.dev/getting-started/requirements](https://statamic.dev/getting-started/requirements)
- [https://github.com/statamic/cms/discussions/8696](https://github.com/statamic/cms/discussions/8696)
- [https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml](https://github.com/github-linguist/linguist/blob/main/lib/linguist/languages.yml)
- [https://statamic.dev/antlers](https://statamic.dev/antlers)
