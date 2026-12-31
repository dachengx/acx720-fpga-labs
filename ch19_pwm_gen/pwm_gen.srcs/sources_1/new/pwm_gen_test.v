`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/31/2026 12:27:26 AM
// Design Name:
// Module Name: pwm_gen_test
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


module pwm_gen_test (
    clk,
    reset_n,

    beep
);
    wire reset = ~reset_n;
    input clk;
    input reset_n;

    output beep;

    reg  [31:0] counter_arr;
    wire [31:0] counter_ccr;

    reg  [24:0] t500ms_dly_cnt;
    reg  [ 2:0] pitch_num;

    parameter T500ms_MAX_CNT = 25'd25000000;

    localparam D1 = 170068, D2 = 151515, D3 = 142857, D4 = 127227, D5 = 113379, D6 = 101010, D7 = 89928;

    assign counter_ccr = counter_arr >> 1;

    pwm_gen pwm_gen (
        .clk        (clk),
        .reset_n    (reset_n),
        .pwm_gen_en (1'b1),
        .counter_arr(counter_arr),
        .counter_ccr(counter_ccr),
        .pwm_out    (beep)
    );

    always @(posedge clk or posedge reset)
        if (reset) t500ms_dly_cnt <= 1'd0;
        else if (t500ms_dly_cnt == T500ms_MAX_CNT - 1'b1) t500ms_dly_cnt <= 1'd0;
        else t500ms_dly_cnt <= t500ms_dly_cnt + 1'b1;

    always @(posedge clk or posedge reset)
        if (reset) pitch_num <= 3'd0;
        else if (t500ms_dly_cnt == T500ms_MAX_CNT - 1'b1) pitch_num <= pitch_num + 1'd1;
        else pitch_num <= pitch_num;

    always @(posedge clk or posedge reset)
        if (reset) counter_arr = 32'd1;
        else begin
            case (pitch_num)
                0: counter_arr = 32'd1;
                1: counter_arr = D1;
                2: counter_arr = D2;
                3: counter_arr = D3;
                4: counter_arr = D4;
                5: counter_arr = D5;
                6: counter_arr = D6;
                7: counter_arr = D7;
            endcase
        end

endmodule
