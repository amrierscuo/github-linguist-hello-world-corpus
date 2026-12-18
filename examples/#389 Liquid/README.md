# #389 Liquid

Interpret a Liquid template with default, interpolation and HTML escaping.

## Verification status

Syntax and behavior: **pending**. Shopify's Liquid reference implementation (Ruby gem), the official toolchain, has not run this sample. Since 2026-12-17 the corpus counts only a language's official or reference toolchain as verification. The LiquidJS 10.30.0 run recorded below used an independent, unofficial implementation, so it is kept as reference evidence and is not counted (reopened on 2026-12-18).

## Toolchain

liquidjs 10.30.0; Node 22.20.0

## Commands and procedure

npm install; node verify.cjs

## Expected result

World e nome assente danno Hello, World!; <World> viene escapato.

## Status

syntax and behavior checked with LiquidJS (unofficial reference run, not counted).

LiquidJS is an independent community implementation of Liquid; the checker calls engine.parse /render and default/escape. test is not an execution on a Shopify store.

Actual verification of 2026-10-08T12:49:20.783420+00:00 on Windows x64: [log](verification/result.json).
The log retains SHA-256 of sorgenti/checker, versioni/comandi real, exit codes, stdout/stderr and test limits.

## Primary sources

- [https://shopify.github.io/liquid/](https://shopify.github.io/liquid/)
- [https://liquidjs.com/tutorials/intro-to-liquid.html](https://liquidjs.com/tutorials/intro-to-liquid.html)
- [https://github.com/harttle/liquidjs](https://github.com/harttle/liquidjs)

## Extension coverage

Verification of the main sample and each variant is recorded separately.

| Extension | File / status |
| --- | --- |
| `.liquid` | [hello.liquid](hello.liquid) created; verification pending (unofficial reference run only) |
