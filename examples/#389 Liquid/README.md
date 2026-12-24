# #389 Liquid

## Verified on December 18, 2026 with Shopify Liquid 5.14.1

Shopify's Liquid 5.14.1 Ruby gem on Ruby 4.0.10 parsed the unchanged `hello.liquid` in strict mode. It rendered `Hello, World!` for `name` World and for no `name`, and `Hello, &lt;World&gt;!` for `<World>`. [Evidence](verification/native_20261218_liquid_ruby.json).

## Earlier run on October 8, 2026 (LiquidJS 10.30.0, unofficial, superseded)

LiquidJS 10.30.0 on Node 22.20.0 parsed and rendered the same three cases. [Evidence](verification/result.json).

<details>
<summary>Earlier instructions and evidence</summary>

Interpret a Liquid template with default, interpolation and HTML escaping.

## Toolchain

liquidjs 10.30.0; Node 22.20.0

## Commands and procedure

npm install; node verify.cjs

## Expected result

World and missing name give Hello, World!; <World> is escaped.

## Status

syntax and behavior checked with LiquidJS (unofficial reference run, not counted).

LiquidJS is an independent community implementation of Liquid; the checker calls engine.parse /render and default/escape. The test is not an execution on a Shopify store.

Actual verification of 2026-10-08T12:49:20.783420+00:00 on Windows x64: [log](verification/result.json).
The log keeps the SHA-256 of sources and checker, the actual versions and commands, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://shopify.github.io/liquid/](https://shopify.github.io/liquid/)
- [https://liquidjs.com/tutorials/intro-to-liquid.html](https://liquidjs.com/tutorials/intro-to-liquid.html)
- [https://github.com/harttle/liquidjs](https://github.com/harttle/liquidjs)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.liquid` | [hello.liquid](hello.liquid) Syntax and behavior verified |

</details>
