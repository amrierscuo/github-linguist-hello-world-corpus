# #098 CSS

Generate Hello, World! in the CSS ::before pseudo-element of .hello and apply the color #123456 in the support page.

## Toolchain

Node.js v22.20.0; css-tree 3.2.1; Google Chrome 154.0.8037.98 (installed file ProductVersion)

## Commands and procedure

From this folder:

```sh
npm install
node check.cjs
```

Open hello.html in the browser. The page script reads the styles
computed by ::before and makes them inspectable in the data-* attributes of the body.
In the test, Chrome was started in headless mode with a temporary profile;
the final DOM shows the content value and the computed color. The
generated text must come from the CSS rule, not from the text of the HTML paragraph.

## Expected result

Parser without errors and valid declarations; the browser resolves content= "Hello, World!" and color=rgb( 18, 52, 86 ).

## Status

syntax and behavior verified.

hello.html loads the CSS and records the actual browser values in data-generated-content and data-generated-color. The verification uses real Chrome with a temporary profile, in addition to the CSS Tree parser; it does not claim a screenshot comparison.

Actual verification of 2026-10-08T11:33:51.391848+00:00 on Windows x64: [log](verification/result.json).
The log includes the SHA-256 hashes of the source and the checkers, versions, commands, exit codes, stdout, stderr and test limits.

## Primary sources

- [https://github.com/csstree/csstree](https://github.com/csstree/csstree)
- [https://www.w3.org/TR/css-content-3/](https://www.w3.org/TR/css-content-3/)
- [https://developer.chrome.com/docs/chromium/headless](https://developer.chrome.com/docs/chromium/headless)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.css` | [hello.css](hello.css) verified |
