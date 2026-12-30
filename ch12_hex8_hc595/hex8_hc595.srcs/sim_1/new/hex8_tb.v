`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/30/2026 12:19:02 AM
// Design Name:
// Module Name: hex8_tb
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


`timescale 1ns / 1ns
`define clk_period 20
module hex8_tb;

    reg clk;
    reg reset_n;
    reg en;

    reg [31:0] disp_data;

    wire [7:0] sel;
    wire [6:0] seg;

    hex8 hex8 (
        .clk      (clk),
        .reset_n  (reset_n),
        .en       (en),
        .disp_data(disp_data),
        .sel      (sel),
        .seg      (seg)
    );

    initial clk = 1;
    always #(`clk_period / 2) clk = ~clk;

    initial begin
        reset_n   = 1'b0;
        en        = 1;
        disp_data = 32'h12345678;
        #(`clk_period * 20);
        reset_n = 1;
        #(`clk_period * 20);
        #20000000;
        disp_data = 32'h87654321;
        #20000000;
        disp_data = 32'h89abcdef;
        #20000000;
        $stop;
    end

endmodule
