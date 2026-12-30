`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/29/2026 08:04:52 PM
// Design Name:
// Module Name: led_ctrl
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
module led_ctrl (
    clk,
    reset_n,

    key_add,
    key_sub,
    key_shift_l,
    key_shift_r,
    led
);
    wire reset = ~reset_n;
    input clk;
    input reset_n;
    input key_add;
    input key_sub;
    input key_shift_l;
    input key_shift_r;

    output [7:0] led;

    reg [7:0] led;

    always @(posedge clk or posedge reset)
        if (reset) led <= 8'b0000_0000;
        else if (key_add) led <= led + 1'b1;
        else if (key_sub) led <= led - 1'b1;
        else if (key_shift_l) led <= (led << 1);
        else if (key_shift_r) led <= (led >> 1);
        else led <= led;

endmodule
