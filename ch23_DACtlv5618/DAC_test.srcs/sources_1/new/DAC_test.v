`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/31/2026 05:04:00 PM
// Design Name:
// Module Name: DAC_test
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


module DAC_test (
    Clk,
    Rst_n,

    DAC_CS_N,
    DAC_DIN,
    DAC_SCLK
);
    input Clk;
    input Rst_n;

    output DAC_CS_N;
    output DAC_DIN;
    output DAC_SCLK;

    reg Start;
    reg [15:0] r_DAC_DATA;
    wire DAC_State;
    wire [15:0] DAC_DATA;
    wire Set_Done;

    vio_0 vio_0 (
        .clk       (Clk),      // input wire clk
        .probe_out0(DAC_DATA)  // output wire [15 : 0] probe_out0
    );

    tlv5618 tlv5618 (
        .Clk  (Clk),
        .Rst_n(Rst_n),

        .DAC_DATA(DAC_DATA),
        .Start   (Start),
        .Set_Done(Set_Done),

        .DAC_CS_N (DAC_CS_N),
        .DAC_DIN  (DAC_DIN),
        .DAC_SCLK (DAC_SCLK),
        .DAC_State(DAC_State)
    );

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) r_DAC_DATA <= 16'd0;
        else if (DAC_State) r_DAC_DATA <= DAC_DATA;

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) Start <= 1'd0;
        else if (r_DAC_DATA != DAC_DATA) Start <= 1'b1;
        else Start <= 1'd0;

endmodule
