`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/31/2026 12:48:20 AM
// Design Name:
// Module Name: music_gen_tb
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

module music_gen_tb ();

    reg  clk;
    reg  reset_n;

    wire beep;

    defparam music_gen.get_pitch.T125ms_MAX_CNT = 24'd62500;

    music_gen music_gen (
        .clk    (clk),
        .reset_n(reset_n),

        .beep(beep)
    );

    initial clk = 0;
    always #(`CLK_PERIOD / 2) clk = ~clk;

    initial begin
        reset_n = 0;
        #(`CLK_PERIOD * 20 + 1);
        reset_n = 1;

        wait (music_gen.pitch_num == 512);
        #200;

        $stop;
    end
endmodule
