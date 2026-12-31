`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/31/2026 12:43:02 AM
// Design Name:
// Module Name: get_pitch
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


module get_pitch (
    clk,
    reset_n,

    pitch_num
);
    wire reset = ~reset_n;
    input clk;
    input reset_n;

    output reg [8:0] pitch_num;

    parameter T125ms_MAX_CNT = 24'd6250000;

    reg [23:0] t125ms_dly_cnt;

    always @(posedge clk or posedge reset)
        if (reset) t125ms_dly_cnt <= 1'd0;
        else if (t125ms_dly_cnt == T125ms_MAX_CNT - 1'b1) t125ms_dly_cnt <= 1'd0;
        else t125ms_dly_cnt <= t125ms_dly_cnt + 1'b1;

    always @(posedge clk or posedge reset)
        if (reset) pitch_num <= 9'd0;
        else if (t125ms_dly_cnt == T125ms_MAX_CNT - 1'b1) pitch_num <= pitch_num + 1'd1;
        else pitch_num <= pitch_num;

endmodule
