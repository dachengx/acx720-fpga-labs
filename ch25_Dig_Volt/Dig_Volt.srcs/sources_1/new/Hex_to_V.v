`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 01/01/2027 12:19:01 PM
// Design Name:
// Module Name: Hex_to_V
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


module Hex_to_V (
    Clk,
    Rst_n,
    ADC_flag,
    Hex_data,
    Voltage
);
    input Clk;
    input Rst_n;
    input ADC_flag;
    input [11:0] Hex_data;

    output [15:0] Voltage;

    reg [21:0] Hex_SUM;
    reg [11:0] Hex;

    reg [ 9:0] cnt;
    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) cnt <= 10'b0;
        else if (ADC_flag) cnt <= cnt + 1'b1;
        else cnt <= cnt;

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) Hex_SUM <= 22'd0;
        else if (cnt == 1023 && ADC_flag) Hex_SUM <= 22'd0;
        else if (ADC_flag) Hex_SUM <= Hex_SUM + Hex_data;
        else Hex_SUM <= Hex_SUM;

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) Hex <= 10'b0;
        else if (cnt == 1023 && ADC_flag) Hex <= Hex_SUM[21:10];
        else Hex <= Hex;

    // Voltage * 1000 = (3.3 * 65536 * Hex) >> 16
    // Voltage * 1000  = ((3.3 / 4096) * 65536 * 1000 * Hex) >> 16  52800

    assign Voltage = (52800 * Hex) >> 16;

endmodule
