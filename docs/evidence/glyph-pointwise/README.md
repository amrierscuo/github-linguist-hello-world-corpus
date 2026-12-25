# Glyph: Pointwise does not start on Cadence OnCloud

These notes explain why the [#253 Glyph](../../../examples/%23253%20Glyph/README.md)
sample, which needs the Cadence® Fidelity® Pointwise® software, is still pending. The
attempts of 2026-12-18 were made in Microsoft Edge on Windows 11.

1. An academic **CFD Simulation** subscription of Cadence OnCloud is active. On 2026-12-18
   it showed 0 of 30 hours used. Its launch button opens a page to choose the application.
2. **Fidelity Pointwise** is one of the three applications offered there.
3. After a click on Fidelity Pointwise, the page stays blank. The server's reply reports an
   error: it cannot allocate a remote resource. This happened on 2026-12-15 and again on
   2026-12-18. Allowing the Cadence sites in the browser's tracking prevention and following
   the official FAQ steps did not change the result.
4. On 2026-12-18 the other two applications, Fidelity CFD and File Manager, failed in the
   same way. That day's attempts were made at about 11:00 UTC, off-peak for the US region.
   No application starts from this subscription, so the problem is not specific to
   Pointwise.

No OnCloud session started, so `hello.glf` could not be run. If one starts, read what
Cadence's academic terms say about sharing output before publishing the result.

On 2026-12-23 the Cadence support portal did not open a case, because that needs Premium
Support. Academic requests go through Cadence's University Program, and a request there was
open on 2026-12-24. A
[request to the Pointwise developers](https://github.com/pointwise/GlyphClientPython/issues/5)
is also open. Progress is tracked in
[issue 3](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/3).

The screenshots of these steps were taken out on 2026-12-24, because Cadence's terms ask
for permission first.
