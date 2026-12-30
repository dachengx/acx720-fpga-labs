`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 07:14:00 PM
// Design Name: 
// Module Name: uart_tx_test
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


`timescale 1ns / 1ps
module uart_tx_test (
    clk,
    reset_n,

    uart_tx,
    led
);
    wire reset = ~reset_n;

    input clk;
    input reset_n;

    output uart_tx;
    output led;

    wire send_en;
    wire [7:0] data_byte;
    wire test_en;
    reg test_en_dly1;
    reg test_en_dly2;

    always @(posedge clk) begin
        test_en_dly1 <= test_en;
        test_en_dly2 <= test_en_dly1;
    end

    assign send_en = test_en_dly1 & !test_en_dly2;

    vio_0 vio_0 (
        .clk       (clk),
        .probe_out0(test_en),
        .probe_out1(data_byte)
    );

    uart_byte_tx uart_byte_tx (
        .clk    (clk),
        .reset_n(reset_n),

        .data_byte(data_byte),
        .send_en  (send_en),
        .baud_set (3'd0),

        .uart_tx   (uart_tx),
        .tx_done   (),
        .uart_state(led)
    );
endmodule
