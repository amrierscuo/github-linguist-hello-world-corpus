# NetLinx syntax check on December 13, 2026

This batch recorded one new main syntax check. The corpus now has 831 main examples with verified syntax and 830 with verified behavior, out of 836.

The repository owner approved downloading NetLinx Studio 3.5 build 960 from Harman's help center.

- **#465 NetLinx**. The AMX NetLinx compiler `nlrc.exe` 2.5.2.300 compiled `hello.axs` with 0 errors and 0 warnings. It also compiled the `.axi` variant through its driver `driver.axs`. A copy with `SEND_STRING` misspelled was rejected with error C10233. No NetLinx controller was available, so behavior remains unverified. [Evidence](../examples/%23465%20NetLinx/verification/native_20261213_nlrc_main.json).

See the [previous checkpoint](VERIFICATION_20261212_830.md).
