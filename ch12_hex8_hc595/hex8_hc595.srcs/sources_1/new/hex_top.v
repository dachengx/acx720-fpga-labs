`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/30/2026 12:06:35 AM
// Design Name:
// Module Name: hex_top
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


module hex_top (
    clk,
    reset_n,
    sh_cp,
    st_cp,
    ds
);

    input clk;
    input reset_n;

    output sh_cp;
    output st_cp;
    output ds;

    wire [31:0] disp_data;
    wire [ 7:0] sel;
    wire [ 6:0] seg;

    vio_0 vio_0 (
        .clk       (clk),
        .probe_out0(disp_data)
    );

    hc595_driver hc595_driver (
        .clk    (clk),
        .reset_n(reset_n),
        .data   ({1'd0, seg, sel}),
        .s_en   (1'b1),
        .sh_cp  (sh_cp),
        .st_cp  (st_cp),
        .ds     (ds)
    );

    hex8 hex8 (
        .clk      (clk),
        .reset_n  (reset_n),
        .en       (1'b1),
        .disp_data(disp_data),
        .sel      (sel),
        .seg      (seg)
    );

endmodule
