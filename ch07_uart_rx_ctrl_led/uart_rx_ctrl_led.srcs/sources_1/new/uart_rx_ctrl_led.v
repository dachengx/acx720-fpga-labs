`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/29/2026 12:26:47 AM
// Design Name:
// Module Name: uart_rx_ctrl_led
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


module uart_rx_ctrl_led (
    Clk,
    Reset_n,
    Led,
    uart_rx
);

    input Clk;
    input Reset_n;
    output Led;
    input uart_rx;

    wire [7:0] ctrl;
    wire [31:0] time_set;
    wire [7:0] rx_data;
    wire rx_done;

    parameter Baud_Set = 3'd4;

    counter_led_4 counter_led (
        .Clk    (Clk),
        .Reset_n(Reset_n),
        .Ctrl   (ctrl),
        .Time   (time_set),
        .Led    (Led)
    );

    uart_cmd uart_cmd (
        .Clk     (Clk),
        .Reset_n (Reset_n),
        .rx_data (rx_data),
        .rx_done (rx_done),
        .ctrl    (ctrl),
        .time_set(time_set)
    );

    uart_byte_rx uart_byte_rx (
        .Clk     (Clk),
        .Reset_n (Reset_n),
        .Baud_Set(Baud_Set),
        .uart_rx (uart_rx),
        .Data    (rx_data),
        .Rx_Done (rx_done)
    );

endmodule
