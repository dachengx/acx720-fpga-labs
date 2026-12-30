`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/29/2026 08:04:22 PM
// Design Name:
// Module Name: key_led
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


module key_led (
    clk,
    reset_n,
    key_in0,
    key_in1,
    key_in2,
    key_in3,
    led
);

    input clk;
    input reset_n;
    input key_in0;
    input key_in1;
    input key_in2;
    input key_in3;

    output [7:0] led;

    wire key_flag0, key_state0;
    wire key_flag1, key_state1;
    wire key_flag2, key_state2;
    wire key_flag3, key_state3;
    wire key_add;
    wire key_sub;
    wire key_shift_l;
    wire key_shift_r;

    assign key_add     = key_flag0 && (~key_state0);
    assign key_sub     = key_flag1 && (~key_state1);
    assign key_shift_l = key_flag2 && (~key_state2);
    assign key_shift_r = key_flag3 && (~key_state3);

    key_filter key_filter0 (
        .clk      (clk),
        .reset_n  (reset_n),
        .key_in   (key_in0),
        .key_flag (key_flag0),
        .key_state(key_state0)
    );

    key_filter key_filter1 (
        .clk      (clk),
        .reset_n  (reset_n),
        .key_in   (key_in1),
        .key_flag (key_flag1),
        .key_state(key_state1)
    );

    key_filter key_filter2 (
        .clk      (clk),
        .reset_n  (reset_n),
        .key_in   (key_in2),
        .key_flag (key_flag2),
        .key_state(key_state2)
    );

    key_filter key_filter3 (
        .clk      (clk),
        .reset_n  (reset_n),
        .key_in   (key_in3),
        .key_flag (key_flag3),
        .key_state(key_state3)
    );

    led_ctrl led_ctrl0 (
        .clk        (clk),
        .reset_n    (reset_n),
        .key_add    (key_add),
        .key_sub    (key_sub),
        .key_shift_l(key_shift_l),
        .key_shift_r(key_shift_r),
        .led        (led)
    );

endmodule
