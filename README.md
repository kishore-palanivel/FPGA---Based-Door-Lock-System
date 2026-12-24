# FPGA-Based Door Lock System

A digital door-lock prototype implemented in Verilog HDL on the Basys 3 FPGA. The design demonstrates password comparison, sequential logic, attempt counting, PWM servo control and automatic relocking without a microcontroller.

## Hardware Demonstration

[▶ Watch the FPGA door lock demonstration (MP4)](demo/Outputvideo.mp4)

[▶ Watch the FPGA door lock demonstration on LinkedIn](https://lnkd.in/p/duCEWSs4)

## Hardware and tools

- Digilent Basys 3, Artix-7 XC7A35T-1CPG236C (Vivado part: `xc7a35tcpg236-1`)
- Vivado 2018.2, Verilog HDL, 100 MHz clock
- Four board switches for digit entry, control inputs, status LEDs and an external hobby servo

## Architecture

```mermaid
flowchart LR
    A[Four-bit digit switches] --> B[Password entry register]
    E[Enter input] --> B
    B --> C[Password comparison and attempt counter]
    D[Admin controls] --> C
    C --> F[Door status and lockout LEDs]
    C --> G[Auto-close timer]
    C --> H[PWM generator]
    G --> H
    H --> I[Servo]
```

## Features and operation

1. Assert reset to initialize the control logic.
2. Enter four hexadecimal digits, using the enter input once per digit. The initial demonstration password is 1234.
3. A matching password opens the door, clears failed attempts and starts an approximately five-second relock timer.
4. Three consecutive incorrect password entries trigger lockout in the supplied RTL.
5. Admin reset clears failed attempts and lockout. When not locked out, admin mode allows the next four entered digits to replace the password.
6. Servo control uses approximately 50 Hz PWM, with nominal 1 ms locked and 2 ms unlocked pulse widths.

## Repository layout

| Path | Purpose |
| --- | --- |
| `rtl/doorlock.v` | Original Verilog module, doorlock_servo |
| `constraints/doorlock.xdc` | Original pin assignments and clock constraint |
| `scripts/create_project.tcl` | Recreate the Vivado project from source |
| `docs/implementation.md` | Archived implementation results and limitations |
| `demo/Outputvideo.mp4` | Hardware demonstration video |

## Build

In Vivado, open the Tcl Console, change to the cloned repository directory, and run:

```tcl
source scripts/create_project.tcl
```

Alternatively, create an RTL project targeting `xc7a35tcpg236-1`, add the Verilog and XDC files, and select `doorlock_servo` as top. Run synthesis, implementation and Generate Bitstream. Use Hardware Manager to program the board after verifying the connections.

## Pin assignments

All ports use LVCMOS33; pin names are FPGA package pins from the supplied XDC.

| Signal | Pin(s) |
| --- | --- |
| clk | W5 |
| digit[0:3] (listed low to high) | V17, V16, W16, W17 |
| reset | U18 |
| enter | W19 |
| admin_mode | R2 |
| admin_reset | T17 |
| count_led[0:3] (listed low to high) | L1, P1, N3, P3 |
| door_open | U16 |
| system_lock | E19 |
| servo | J1 |

Verify board connector mapping and servo compatibility before wiring. Use a suitable external servo power supply and common ground; do not power the motor from an FPGA signal pin.

## Archived implementation results

The supplied Vivado reports show 51 LUTs, 97 registers, positive setup slack of 5.016 ns and all user-specified timing constraints met. See [implementation notes](docs/implementation.md) for the warnings and scope of the results.

## Limitations

This is an educational prototype, not a production security system. The original RTL has unprotected administrative controls, no explicit input synchronization/debounce, and a volatile password. Reset clears lockout but does not explicitly restore the password. The original archive contains no dedicated testbench. The source is preserved without functional modifications; no new simulation, synthesis or hardware validation was performed for this upload.
