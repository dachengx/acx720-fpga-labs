`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/29/2026 04:26:46 PM
// Design Name:
// Module Name: fsm_hello_tb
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
module fsm_hello_tb;

    reg clk;
    reg reset_n;

    reg data_valid;
    reg [7:0] data_in;

    wire check_ok;

    fsm_hello fsm_hello (
        .clk       (clk),
        .reset_n   (reset_n),
        .data_valid(data_valid),
        .data_in   (data_in),
        .check_ok  (check_ok)
    );

    initial clk = 1;
    always #(`CLK_PERIOD / 2) clk = ~clk;

    initial begin
        reset_n    = 0;
        data_valid = 0;
        data_in    = 0;
        #(`CLK_PERIOD * 20);
        reset_n = 1;
        #(`CLK_PERIOD * 20 + 1);

        repeat (2) begin
            gen_char("I");
            #(`CLK_PERIOD);
            gen_char("A");
            #(`CLK_PERIOD);
            gen_char("h");
            #(`CLK_PERIOD);
            gen_char("e");
            #(`CLK_PERIOD);
            gen_char("l");
            #(`CLK_PERIOD);
            gen_char("l");
            #(`CLK_PERIOD);
            gen_char("l");
            #(`CLK_PERIOD);
            gen_char("h");
            #(`CLK_PERIOD);
            gen_char("e");
            #(`CLK_PERIOD);
            gen_char("l");
            #(`CLK_PERIOD);
            gen_char("l");
            #(`CLK_PERIOD);
            gen_char("o");
            #(`CLK_PERIOD);
            gen_char("e");
            #(`CLK_PERIOD);
            gen_char("h");
            #(`CLK_PERIOD);
            gen_char("h");
            #(`CLK_PERIOD);
            gen_char("o");
            #(`CLK_PERIOD);
        end

        #200;
        $stop;
    end

    task gen_char;
        input [7:0] char;
        begin
            data_in    = char;
            data_valid = 1'b1;
            #(`CLK_PERIOD);
            data_valid = 1'b0;
        end
    endtask

endmodule
