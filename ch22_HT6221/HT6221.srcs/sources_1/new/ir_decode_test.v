`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/31/2026 03:53:32 PM
// Design Name:
// Module Name: ir_decode_test
// Project Name:
// Target Devices:
// Tool Versions:
// Description:
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////


module ir_decode_test (
    clk,
    reset_n,

    iIR
);

    input clk;
    input reset_n;

    input iIR;

    wire dec_done;
    wire [15:0] ir_data;
    wire [15:0] ir_addr;

    ir_decode ir_decode (
        .clk    (clk),
        .reset_n(reset_n),

        .iIR(iIR),

        .dec_done(dec_done),
        .ir_data (ir_data),
        .ir_addr (ir_addr)
    );

    vio_0 vio_0 (
        .clk      (clk),      // input wire clk
        .probe_in0(ir_data),  // input wire [16 : 0] probe_in0
        .probe_in1(ir_addr)   // input wire [16 : 0] probe_in1
    );

endmodule
