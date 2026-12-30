`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/29/2026 04:30:39 PM
// Design Name:
// Module Name: fsm_hello_test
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


module fsm_hello_test (
    clk,
    reset_n,

    uart_rx,
    led
);
    wire reset = ~reset_n;
    input clk;
    input reset_n;

    input uart_rx;

    output led;
    reg        led;

    wire [7:0] data;
    wire       data_valid;

    wire       check_ok;

    uart_byte_rx uart_byte_rx (
        .clk    (clk),
        .reset_n(reset_n),

        .baud_set(3'd0),
        .uart_rx (uart_rx),

        .data_byte(data),
        .rx_done  (data_valid)
    );

    fsm_hello fsm_hello (
        .clk    (clk),
        .reset_n(reset_n),

        .data_valid(data_valid),
        .data_in   (data),

        .check_ok(check_ok)
    );

    always @(posedge clk or posedge reset)
        if (reset) led <= 1'b0;
        else if (check_ok) led <= ~led;
        else led <= led;

endmodule
