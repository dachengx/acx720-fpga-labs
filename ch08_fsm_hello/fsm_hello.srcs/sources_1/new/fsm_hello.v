`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/29/2026 04:19:11 PM
// Design Name:
// Module Name: fsm_hello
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


module fsm_hello (
    clk,
    reset_n,

    data_valid,
    data_in,

    check_ok
);

    input clk;
    input reset_n;
    wire reset = ~reset_n;

    input data_valid;
    input [7:0] data_in;

    output check_ok;
    reg check_ok;

    localparam
		CHECK_h= 5'b0_0001,
		CHECK_e= 5'b0_0010,
		CHECK_l1= 5'b0_0100,
		CHECK_l2= 5'b0_1000,
		CHECK_o= 5'b1_0000;

    reg [4:0] state;

    always @(posedge clk or posedge reset)
        if (reset) begin
            check_ok <= 1'b0;
            state    <= CHECK_h;
        end else begin
            case (state)
                CHECK_h: begin
                    check_ok <= 1'b0;
                    if (data_valid && data_in == "h") state <= CHECK_e;
                    else state <= CHECK_h;
                end

                CHECK_e:
                if (data_valid && data_in == "e") state <= CHECK_l1;
                else if (data_valid && data_in == "h") state <= CHECK_e;
                else if (data_valid) state <= CHECK_h;
                else state <= CHECK_e;

                CHECK_l1:
                if (data_valid && data_in == "l") state <= CHECK_l2;
                else if (data_valid && data_in == "h") state <= CHECK_e;
                else if (data_valid) state <= CHECK_h;
                else state <= CHECK_l1;

                CHECK_l2:
                if (data_valid && data_in == "l") state <= CHECK_o;
                else if (data_valid && data_in == "h") state <= CHECK_e;
                else if (data_valid) state <= CHECK_h;
                else state <= CHECK_l2;

                CHECK_o:
                if (data_valid && data_in == "h") state <= CHECK_e;
                else if (data_valid) begin
                    state <= CHECK_h;
                    if (data_in == "o") check_ok <= 1'b1;
                    else check_ok <= 1'b0;
                end else state <= CHECK_o;

                default: state <= CHECK_h;
            endcase
        end

endmodule
