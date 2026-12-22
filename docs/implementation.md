# Archived implementation results

Source: Vivado 2018.2 routed/placed reports supplied in the original project ZIP, dated 24 April 2026. These are historical tool outputs, not newly reproduced measurements.

| Metric | Reported value |
| --- | --- |
| Target | xc7a35tcpg236-1 |
| Clock constraint | 10 ns (100 MHz) |
| Slice LUTs | 51 / 20,800 (0.25%) |
| Slice registers | 97 / 41,600 (0.23%) |
| Block RAM | 0 / 50 |
| DSP | 0 / 90 |
| Bonded IOB | 16 / 106 |
| Setup WNS | +5.016 ns |
| Hold WHS | +0.165 ns |
| TNS / THS | 0 ns / 0 ns |
| Fully routed nets | 153 / 153 routable nets |
| Routing errors | 0 |
| Estimated on-chip power | 0.074 W (low confidence; not measured) |

The timing report states that all user-specified timing constraints were met. The routed DRC report contains one CFGBVS-1 warning (configuration voltage properties missing). The methodology report contains 15 TIMING-18 warnings (missing input/output delay constraints). These results do not establish full timing or functional verification.

## Source-review observations

- The lockout threshold is three failed four-digit entries because the comparison uses the previous wrong-attempt count of two.
- Admin controls are not independently authenticated.
- Mechanical controls have no explicit synchronizers or debounce filters.
- The four-digit input accepts hexadecimal values.
- The password is initialized in RTL but is not persistent across reconfiguration, and reset does not explicitly restore the initial value.
- The PWM period is 2,000,001 cycles due to the inclusive counter comparison; nominal period is 20 ms.
- Timer and main-logic assignments overlap; behavior for simultaneous timer expiry and control events deserves simulation.
- No dedicated testbench was present in the supplied archive.

The original archive also contained a generated bitstream and build artifacts. They are not included in this source-only publication; the build can be recreated using Vivado. The provided Tcl script is newly authored and has not been executed in Vivado here.
