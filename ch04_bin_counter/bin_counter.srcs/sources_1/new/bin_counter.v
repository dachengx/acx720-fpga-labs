`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 11:30:04 AM
// Design Name: 
// Module Name: bin_counter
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


module bin_counter (
    clk,
    reset_n,
    led
);
    input clk;
    input reset_n;
    output led;
    reg led;

    assign reset = ~reset_n;
    parameter MCNT = 24_999_999;

    reg [24:0] cnt;

    always @(posedge clk or posedge reset)
        if (reset) cnt <= 25'd0;
        else if (cnt === MCNT) cnt <= 25'd0;
        else cnt <= cnt + 1'b1;

    always @(posedge clk or posedge reset)
        if (reset) led <= 1'b1;
        else if (cnt == MCNT) led <= ~led;
        else led <= led;

    ila_0 ila_0 (
        .clk   (clk),
        .probe0(cnt),
        .probe1(led)
    );

endmodule
