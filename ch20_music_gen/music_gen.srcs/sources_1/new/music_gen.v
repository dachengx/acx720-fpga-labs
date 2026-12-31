`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/31/2026 12:41:02 AM
// Design Name:
// Module Name: music_gen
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


module music_gen (
    clk,
    reset_n,

    beep
);
    wire reset = ~reset_n;
    input clk;
    input reset_n;
    output beep;

    reg  [31:0] counter_arr;
    wire [31:0] counter_ccr;


    wire [ 8:0] pitch_num;
    wire [ 4:0] pitch;

    localparam DL1 = 340136,
    DL2 = 303030,
    DL3 = 285714,
    DL4 = 255102,
    DL5 = 226244,
    DL6 = 201613,
    DL7 = 179856,

    D1 = 170068,
    D2 = 151515,
    D3 = 142857,
    D4 = 127227,
    D5 = 113379,
    D6 = 101010,
    D7 = 89928,

    DH1 = 84889,
    DH2 = 75643,
    DH3 = 71429,
    DH4 = 63613,
    DH5 = 56689,
    DH6 = 50505,
    DH7 = 44964;

    music_rom music_rom (
        .clka(clk),

        .addra(pitch_num),
        .douta(pitch)
    );

    get_pitch get_pitch (
        .clk    (clk),
        .reset_n(reset_n),

        .pitch_num(pitch_num)
    );

    always @(posedge clk or posedge reset)
        if (reset) counter_arr = 32'd1;
        else begin
            case (pitch)
                5'b01_001: counter_arr = DL1;
                5'b01_010: counter_arr = DL2;
                5'b01_011: counter_arr = DL3;
                5'b01_100: counter_arr = DL4;
                5'b01_101: counter_arr = DL5;
                5'b01_110: counter_arr = DL6;
                5'b01_111: counter_arr = DL7;

                5'b10_001: counter_arr = D1;
                5'b10_010: counter_arr = D2;
                5'b10_011: counter_arr = D3;
                5'b10_100: counter_arr = D4;
                5'b10_101: counter_arr = D5;
                5'b10_110: counter_arr = D6;
                5'b10_111: counter_arr = D7;

                5'b11_001: counter_arr = DH1;
                5'b11_010: counter_arr = DH2;
                5'b11_011: counter_arr = DH3;
                5'b11_100: counter_arr = DH4;
                5'b11_101: counter_arr = DH5;
                5'b11_110: counter_arr = DH6;
                5'b11_111: counter_arr = DH7;

                default: counter_arr = 32'd1;
            endcase
        end

    assign counter_ccr = counter_arr >> 1;

    pwm_gen pwm_gen (
        .clk        (clk),
        .reset_n    (reset_n),
        .pwm_gen_en (1'b1),
        .counter_arr(counter_arr),
        .counter_ccr(counter_ccr),
        .pwm_out    (beep)
    );

endmodule
