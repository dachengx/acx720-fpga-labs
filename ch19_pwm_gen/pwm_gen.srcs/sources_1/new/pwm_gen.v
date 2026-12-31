`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/31/2026 12:14:18 AM
// Design Name:
// Module Name: pwm_gen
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


module pwm_gen (
    clk,
    reset_n,

    pwm_gen_en,
    counter_arr,
    counter_ccr,
    pwm_out
);
    wire reset = ~reset_n;
    input clk;
    input reset_n;
    input pwm_gen_en;
    input [31:0] counter_arr;
    input [31:0] counter_ccr;
    output pwm_out;

    reg pwm_out;
    reg [31:0] pwm_gen_cnt;

    always @(posedge clk or posedge reset)
        if (reset) pwm_gen_cnt <= 32'd1;
        else if (pwm_gen_en) begin
            if (pwm_gen_cnt <= 32'd1) pwm_gen_cnt <= counter_arr;
            else pwm_gen_cnt <= pwm_gen_cnt - 1'b1;
        end else pwm_gen_cnt <= counter_arr;

    always @(posedge clk or posedge reset)
        if (reset) pwm_out <= 1'b0;
        else if (pwm_gen_cnt <= counter_ccr) pwm_out <= 1'b1;
        else pwm_out <= 1'b0;

endmodule
