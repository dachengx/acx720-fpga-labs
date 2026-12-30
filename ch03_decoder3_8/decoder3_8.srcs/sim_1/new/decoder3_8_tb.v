`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 10:56:10 AM
// Design Name: 
// Module Name: decoder3_8_tb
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
module decoder3_8_tb ();
    reg a;
    reg b;
    reg c;
    wire [7:0] out;
    decoder3_8 decoder3_8 (
        .a  (a),
        .b  (b),
        .c  (c),
        .out(out)
    );
    initial begin
        a = 0;
        b = 0;
        c = 0;
        #200;
        a = 0;
        b = 0;
        c = 1;
        #200;
        a = 0;
        b = 1;
        c = 0;
        #200;
        a = 0;
        b = 1;
        c = 1;
        #200;
        a = 1;
        b = 0;
        c = 0;
        #200;
        a = 1;
        b = 0;
        c = 1;
        #200;
        a = 1;
        b = 1;
        c = 0;
        #200;
        a = 1;
        b = 1;
        c = 1;
        #200;
        $stop;
    end
endmodule
