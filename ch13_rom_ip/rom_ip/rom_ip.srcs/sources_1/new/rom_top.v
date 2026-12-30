`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/30/2026 11:15:34 AM
// Design Name:
// Module Name: rom_top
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


// `define DIST_MEM
`define BLK_MEM

module rom_top (
    clk,

    addr,
    dout
);

    input clk;
    input [7:0] addr;
    output [7:0] dout;

`ifdef DIST_MEM

    dist_mem_rom_ip rom (
        .a   (addr),  // input wire [7 : 0] a
        .clk (clk),   // input wire clk
        .spo (dout),  // output wire [7 : 0] spo
        .qspo()       // output wire [7 : 0] qspo
    );

`elsif BLK_MEM

    blk_mem_rom_ip rom (
        .clka (clk),   // input wire clka
        .addra(addr),  // input wire [7 : 0] addra
        .douta(dout)   // output wire [7 : 0] douta
    );

`endif

endmodule
