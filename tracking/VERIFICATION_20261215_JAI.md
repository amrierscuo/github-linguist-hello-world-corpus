# Jai verification on December 15, 2026

This batch verified the syntax and behavior of **#330 Jai** with Jacket 0.46.1 from its public GitHub release. The unchanged sample passed the compiler check, ran in Jacket's interpreter, and compiled to a native Windows executable. Both execution modes printed exactly `Hello, World!` followed by a newline.

Jacket is an independent, unofficial Jai implementation, not Thekla's official compiler. The evidence therefore records the toolchain and this compatibility scope explicitly. The corpus now has 832 main samples with verified syntax and 831 with verified behavior, out of 836.

See the [full evidence record](../examples/%23330%20Jai/verification/native_20261215_jacket_main.json) and [example instructions](../examples/%23330%20Jai/README.md).

## Update on December 17, 2026

This run is no longer counted as verification. The corpus now counts only a language's official or reference toolchain, and Jacket is an unofficial implementation. #330 Jai is pending again; the evidence record is kept as reference. The corpus has 832 main samples with verified syntax and 830 with verified behavior.
