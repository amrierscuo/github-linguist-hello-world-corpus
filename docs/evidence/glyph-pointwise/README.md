# Glyph: Pointwise does not start on Cadence OnCloud

Screenshots taken on 2026-12-18 in Microsoft Edge on Windows 11. They show why the
[#253 Glyph](../../../examples/%23253%20Glyph/README.md) sample is still pending.
Personal account details were cropped out or masked.

1. An academic **CFD Simulation** OnCloud subscription is active, with 0 of 30 hours used.
   **LAUNCH** opens the Cadence OnCloud app chooser.

   ![LAUNCH on the CFD Simulation product](1-launch.png)

2. The chooser lists **Fidelity Pointwise** under Meshing. Its tile has no icon,
   unlike Fidelity CFD.

   ![Fidelity Pointwise tile without an icon](2-choose-pointwise.png)

3. After a click on Fidelity Pointwise the page stays blank. The only network request is
   `url?appid=Pointwise&product=cfdec`. In earlier attempts (2026-12-15) its response body
   reported status `ERROR`, code 500, "Unable to allocate remote resource. Try again."
   Tracking-prevention exceptions for both Cadence hosts and the official FAQ steps
   did not change the result.

   ![Blank page after the click, with the single request](3-blank-after-click.png)

4. On 2026-12-18 the same response body came back, and the other apps in the chooser fail
   the same way: Fidelity CFD (`appid=fidelity`) and even File Manager (`appid=explorer`)
   leave a blank page with the response
   `{"status":"ERROR","statusCode":"500","message":"Inside /applink/url,Error received from util.generateAppStreamLink with error Unable to allocate remote resource. Try again."}`.
   The attempts were made at about 11:00 UTC, off-peak for the US region. No OnCloud app
   can be started from this subscription, so the problem is not specific to Pointwise.

   ![Fidelity CFD also stays blank](4-fidelity-cfd-blank.png)

   ![File Manager also stays blank](5-file-manager-blank.png)

No OnCloud session started, so `hello.glf` could not be run. A request to the Cadence
University Program had no reply as of 2026-12-18.

On 2026-12-23 the Cadence support portal refused to open a case: "Premium Support is
required to create case". University users are told to contact their Cadence university
representative, so Cadence has been asked who that is. A
[request to the Pointwise developers](https://github.com/pointwise/GlyphClientPython/issues/5)
is also open. Progress is tracked in
[issue 3](https://github.com/amrierscuo/github-linguist-hello-world-corpus/issues/3).
