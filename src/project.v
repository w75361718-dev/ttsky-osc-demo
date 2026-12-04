/*
 * Copyright (c) 2026 w75361718-dev
 * SPDX-License-Identifier: Apache-2.0
 *
 * Project: RC Oscillator Demo
 * Technology: SKY130
 * Area: 2x2 Tiny Tapeout tiles
 * Core supply: 1.8 V
 *
 * Top-level interface for a custom analog/mixed-signal design.
 * This file is an interface stub used for chip integration.
 *
 * Planned functions:
 *   - 6-bit digital frequency trimming
 *   - Oscillator enable
 *   - Analog monitor enable
 *   - Oscillator clock and divided-clock outputs
 *   - Digital control-bit monitoring
 *   - Buffered oscillator waveform output
 *   - Internal comparator VREF monitor output
 */

`default_nettype none

module tt_um_w75361718_dev_osc (

    // ------------------------------------------------------------
    // Power supplies
    // uses_vapwr: false
    // ------------------------------------------------------------
    input  wire       VGND,
    input  wire       VDPWR,

    // ------------------------------------------------------------
    // Dedicated digital inputs
    //
    // ui_in[5:0] : Frequency trim code
    //              bit 0 = LSB, bit 5 = MSB
    // ui_in[6]   : Analog monitor enable
    //              1 = enabled, 0 = disabled
    // ui_in[7]   : Oscillator enable
    //              1 = run, 0 = stop
    // ------------------------------------------------------------
    input  wire [7:0] ui_in,

    // ------------------------------------------------------------
    // Dedicated digital outputs
    //
    // uo_out[0] : Oscillator clock
    // uo_out[1] : Oscillator clock / 2
    // uo_out[2] : Oscillator clock / 4
    // uo_out[3] : Oscillator clock / 8
    // uo_out[4] : Oscillator clock / 16
    // uo_out[5] : Oscillator clock / 32
    // uo_out[6] : Oscillator clock / 64
    // uo_out[7] : Oscillator clock / 128
    // ------------------------------------------------------------
    output wire [7:0] uo_out,

    // ------------------------------------------------------------
    // Bidirectional digital interfaces
    //
    // Planned use: all eight interfaces operate as outputs.
    //
    // uio_out[5:0] : Frequency trim control-bit monitors
    // uio_out[6]   : Analog monitor enable state
    // uio_out[7]   : Oscillator enable state
    //
    // uio_oe is active high:
    //   0 = input mode
    //   1 = output mode
    //
    // The actual circuit must implement the output signals and
    // drive the corresponding output-enable signals.
    // ------------------------------------------------------------
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,

    // ------------------------------------------------------------
    // Analog interfaces
    //
    // analog_pins: 2
    //
    // ua[0] : Buffered oscillator core waveform output
    // ua[1] : Internal comparator VREF monitor output
    //
    // ua[5:2] : Unused
    // ua[7:6] : Not available for user analog connections
    //
    // Keep the standard 8-bit inout declaration even though
    // this project uses only two analog connections as outputs.
    // ------------------------------------------------------------
    inout  wire [7:0] ua,

    // ------------------------------------------------------------
    // Standard Tiny Tapeout control interfaces
    //
    // ena   : Platform-provided design enable
    // clk   : Standard external clock input
    //         Not required by the planned free-running oscillator
    // rst_n : Standard active-low reset
    // ------------------------------------------------------------
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

    // Intentionally empty.
    //
    // This module declares the interface for chip integration.
    // The oscillator, VREF generator, trim circuitry, monitor
    // buffers, dividers and digital connections must be implemented
    // in the actual circuit and physical layout.
    //
    // The final GDS and LEF must use this top-level name and match
    // the interface declared above.

endmodule
