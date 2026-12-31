//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/31/2026 12:16:31 AM
// Design Name:
// Module Name: pwm_gen_tb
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
`define CLK_PERIOD 20

module pwm_gen_tb;

    reg         clk;
    reg         reset_n;
    reg         pwm_gen_en;
    reg  [31:0] counter_arr;
    reg  [31:0] counter_ccr;
    wire        pwm_out;

    pwm_gen pwm_gen (
        .clk        (clk),
        .reset_n    (reset_n),
        .pwm_gen_en (pwm_gen_en),
        .counter_arr(counter_arr),
        .counter_ccr(counter_ccr),
        .pwm_out    (pwm_out)
    );

    initial clk = 0;
    always #(`CLK_PERIOD / 2) clk = ~clk;

    initial begin
        reset_n     = 0;
        pwm_gen_en  = 0;
        counter_arr = 0;
        counter_ccr = 0;
        #(`CLK_PERIOD * 20 + 1);
        reset_n = 1;
        #(`CLK_PERIOD * 10 + 1);

        counter_arr = 1000;
        counter_ccr = 400;
        #(`CLK_PERIOD * 10);
        pwm_gen_en = 1;
        #100050;

        counter_ccr = 700;
        #100050;
        pwm_gen_en  = 0;

        counter_arr = 500;
        counter_ccr = 250;
        #(`CLK_PERIOD * 10);
        pwm_gen_en = 1;
        #50050;
        counter_ccr = 100;
        #50050;
        pwm_gen_en = 0;

        #200;
        $stop;
    end

endmodule
