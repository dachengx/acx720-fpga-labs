`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/30/2026 07:15:51 PM
// Design Name:
// Module Name: ctrl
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


module ctrl (
    clk,
    reset_n,
    key_flag,
    key_state,
    rx_done,
    tx_done,
    addra,
    addrb,
    wea,
    send_en
);
    wire reset = ~reset_n;
    input clk;
    input reset_n;
    input key_flag;
    input key_state;
    input rx_done;
    input tx_done;
    output [7:0] addrb;
    output [7:0] addra;
    output wea;
    output send_en;

    reg [7:0] addrb;
    reg [7:0] addra;
    reg send_en;
    reg send_state;
    reg send_1st_en;
    reg tx_done_dly1;
    reg tx_done_dly2;
    reg tx_done_dly3;
    wire send_en_pre;

    assign wea = rx_done;

    always @(posedge clk or posedge reset)
        if (reset) addra <= 8'd0;
        else if (rx_done) addra <= addra + 1'b1;
        else addra <= addra;

    always @(posedge clk or posedge reset)
        if (reset) send_state <= 1'b0;
        else if (key_flag && !key_state) send_state <= ~send_state;
        else send_state <= send_state;

    always @(posedge clk or posedge reset)
        if (reset) addrb <= 8'd0;
        else if (tx_done && send_state == 1'b1) addrb <= addrb + 8'd1;
        else addrb <= addrb;

    always @(posedge clk or posedge reset)
        if (reset) send_1st_en <= 1'b0;
        else if (key_flag && !key_state && send_state == 1'b0) send_1st_en <= 1'b1;
        else send_1st_en <= 1'b0;

    always @(posedge clk or posedge reset)
        if (reset) begin
            tx_done_dly1 <= 1'b0;
            tx_done_dly2 <= 1'b0;
            tx_done_dly3 <= 1'b0;
        end else begin
            tx_done_dly1 <= tx_done;
            tx_done_dly2 <= tx_done_dly1;
            tx_done_dly3 <= tx_done_dly2;
        end

    assign send_en_pre = send_1st_en | (tx_done_dly3 && send_state == 1'b1);

    always @(posedge clk or posedge reset)
        if (reset) send_en <= 1'b0;
        else send_en <= send_en_pre;

endmodule
