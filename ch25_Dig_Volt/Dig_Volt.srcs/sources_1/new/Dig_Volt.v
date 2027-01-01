`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 01/01/2027 12:12:38 PM
// Design Name:
// Module Name: Dig_Volt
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


module Dig_Volt (
    Clk,
    Rst_n,
    key_in,

    ADC_SCLK,
    ADC_CS_N,
    ADC_DOUT,
    ADC_DIN,

    SH_CP,
    ST_CP,
    DS
);
    input Clk;
    input Rst_n;
    input key_in;

    output ADC_SCLK;
    output ADC_CS_N;
    input ADC_DOUT;
    output ADC_DIN;
    // input En_Conv;
    // output ADC_State;

    output SH_CP;  // shift clock
    output ST_CP;  // latch data clock
    output DS;  // shift serial data

    wire [2:0] ADC_CHSEL;
    wire Conv_Done;
    wire [11:0] Data;
    wire [15:0] Voltage;
    wire [15:0] Voltage_BCD;
    wire [31:0] disp_data;

    Channel_Slect Channel_Slect (
        .Clk      (Clk),
        .Rst_n    (Rst_n),
        .key_in   (key_in),
        .ADC_CHSEL(ADC_CHSEL)
    );
    /*
	ISSP_CHSEL ISSP_CHSEL(
		.probe(ADC_CHSEL)
    );
	*/

    adc128s102 adc128s102 (
        .Clk      (Clk),
        .Rst_n    (Rst_n),
        .Channel  (ADC_CHSEL),
        .Data     (Data),
        .En_Conv  (1'b1),
        .Conv_Done(Conv_Done),
        .ADC_State(),
        .DIV_PARAM(8'd2),
        .ADC_SCLK (ADC_SCLK),
        .ADC_DOUT (ADC_DOUT),
        .ADC_DIN  (ADC_DIN),
        .ADC_CS_N (ADC_CS_N)
    );
    /*
	ISSP_ADC ISSP_ADC(
		.probe(Data)
    );
    */

    Hex_to_V Hex_to_V (
        .Clk     (Clk),
        .Rst_n   (Rst_n),
        .ADC_flag(Conv_Done),
        .Hex_data(Data),
        .Voltage (Voltage)
    );
    /*
	ISSP_V ISSP_V(
		.probe(Voltage)
    );
	*/

    Binary_to_BCD Binary_to_BCD (
        .Clk         (Clk),
        .Rst_n       (Rst_n),
        .Do_Translate(1'b1),
        .Bin         (Voltage),
        .Bcd         (Voltage_BCD),
        .Done_Sig    ()
    );
    /*
	ISSP_HEX ISSP_HEX(
		.probe(disp_data)
    );
    */

    assign disp_data = {4'hC, 4'hd, {1'b0, ADC_CHSEL}, 4'he, Voltage_BCD};

    HEX_top HEX_top (
        .Clk      (Clk),
        .Rst_n    (Rst_n),
        .disp_data(disp_data),  // Voltage_BCD
        .SH_CP    (SH_CP),
        .ST_CP    (ST_CP),
        .DS       (DS)
    );

endmodule
