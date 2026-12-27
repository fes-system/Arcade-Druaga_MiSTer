// SPDX-License-Identifier: GPL-3.0-or-later
// FES: inferred RAMs for Agilex. Keep the extra output register on each read.

// The two CPUs share a clock. In the video RAMs B has its own clock and
// never writes. A write returns its new byte on that port. The design must
// not depend on a simultaneous access by the other port to that byte.
module DPRAM2K_8 (
    input wire [10:0] address_a, address_b,
    input wire clock_a, clock_b,
    input wire [7:0] data_a, data_b,
    input wire wren_a, wren_b,
    output reg [7:0] q_a, q_b
);
    reg [7:0] mem [0:2047];
    reg [7:0] sample_a, sample_b;
    integer i;

    initial begin
        for (i = 0; i < 2048; i = i + 1)
            mem[i] = 0;
        sample_a = 0;
        sample_b = 0;
        q_a = 0;
        q_b = 0;
    end

    always @(posedge clock_a) begin
        if (wren_a) mem[address_a] <= data_a;
        sample_a <= wren_a ? data_a : mem[address_a];
        q_a <= sample_a;
    end

    always @(posedge clock_b) begin
        if (wren_b) mem[address_b] <= data_b;
        sample_b <= wren_b ? data_b : mem[address_b];
        q_b <= sample_b;
    end
endmodule

// Sprite line buffers. Both clocks are VCLK. The read enable gates the
// memory access, while the output register always advances.
module DPRAM512_4 (
    input wire [3:0] data,
    input wire inclock, outclock,
    input wire [8:0] rdaddress,
    input wire rden,
    input wire [8:0] wraddress,
    input wire wren,
    output reg [3:0] q
);
    reg [3:0] mem [0:511];
    reg [3:0] sample;
    integer i;

    initial begin
        for (i = 0; i < 512; i = i + 1)
            mem[i] = 0;
        sample = 0;
        q = 0;
    end

    always @(posedge inclock) begin
        if (wren) mem[wraddress] <= data;
        if (rden) sample <= mem[rdaddress];
    end

    always @(posedge outclock)
        q <= sample;
endmodule
