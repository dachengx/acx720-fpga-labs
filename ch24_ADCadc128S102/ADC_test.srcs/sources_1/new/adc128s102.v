`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 12/31/2026 09:26:18 PM
// Design Name:
// Module Name: adc128s102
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


module adc128s102 (
    Clk,
    Rst_n,

    Channel,
    Data,

    En_Conv,
    Conv_Done,
    ADC_State,
    DIV_PARAM,

    ADC_SCLK,
    ADC_DOUT,
    ADC_DIN,
    ADC_CS_N
);

    input Clk;
    input Rst_n;
    input [2:0] Channel;
    output reg [11:0] Data;

    input En_Conv;
    output reg Conv_Done;
    output ADC_State;
    input [7:0] DIV_PARAM;

    output reg ADC_SCLK;
    output reg ADC_CS_N;
    input ADC_DOUT;
    output reg ADC_DIN;

    reg [2:0] r_Channel;
    reg [11:0] r_data;

    reg [7:0] DIV_CNT;
    reg SCLK2X;

    reg [5:0] SCLK_GEN_CNT;

    reg en;

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) r_Channel <= 3'd0;
        else if (En_Conv) r_Channel <= Channel;
        else r_Channel <= r_Channel;

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) en <= 1'b0;
        else if (En_Conv) en <= 1'b1;
        else if (Conv_Done) en <= 1'b0;
        else en <= en;

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) DIV_CNT <= 8'd0;
        else if (en) begin
            if (DIV_CNT == (DIV_PARAM - 1'b1)) DIV_CNT <= 8'd0;
            else DIV_CNT <= DIV_CNT + 1'b1;
        end else DIV_CNT <= 8'd0;

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) SCLK2X <= 1'b0;
        else if (en && (DIV_CNT == (DIV_PARAM - 1'b1))) SCLK2X <= 1'b1;
        else SCLK2X <= 1'b0;

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) SCLK_GEN_CNT <= 6'd0;
        else if (SCLK2X && en) begin
            if (SCLK_GEN_CNT == 6'd33) SCLK_GEN_CNT <= 6'd0;
            else SCLK_GEN_CNT <= SCLK_GEN_CNT + 1'd1;
        end else SCLK_GEN_CNT <= SCLK_GEN_CNT;

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) begin
            ADC_SCLK <= 1'b1;
            ADC_CS_N <= 1'b1;
            ADC_DIN  <= 1'b1;
        end else if (en) begin
            if (SCLK2X) begin
                case (SCLK_GEN_CNT)
                    6'd0: begin
                        ADC_CS_N <= 1'b0;
                    end
                    6'd1: begin
                        ADC_SCLK <= 1'b0;
                        ADC_DIN  <= 1'b0;
                    end
                    6'd2: begin
                        ADC_SCLK <= 1'b1;
                    end
                    6'd3: begin
                        ADC_SCLK <= 1'b0;
                    end
                    6'd4: begin
                        ADC_SCLK <= 1'b1;
                    end
                    6'd5: begin
                        ADC_SCLK <= 1'b0;
                        ADC_DIN  <= r_Channel[2];
                    end  // addr[2]
                    6'd6: begin
                        ADC_SCLK <= 1'b1;
                    end
                    6'd7: begin
                        ADC_SCLK <= 1'b0;
                        ADC_DIN  <= r_Channel[1];
                    end  // addr[1]
                    6'd8: begin
                        ADC_SCLK <= 1'b1;
                    end
                    6'd9: begin
                        ADC_SCLK <= 1'b0;
                        ADC_DIN  <= r_Channel[0];
                    end  // addr[0]

                    6'd10, 6'd12, 6'd14, 6'd16, 6'd18, 6'd20, 6'd22, 6'd24, 6'd26, 6'd28, 6'd30, 6'd32: begin
                        ADC_SCLK <= 1'b1;
                        r_data   <= {r_data[10:0], ADC_DOUT};
                    end

                    6'd11, 6'd13, 6'd15, 6'd17, 6'd19, 6'd21, 6'd23, 6'd25, 6'd27, 6'd29, 6'd31: begin
                        ADC_SCLK <= 1'b0;
                    end

                    6'd33: begin
                        ADC_CS_N <= 1'b1;
                    end
                    default: begin
                        ADC_CS_N <= 1'b1;
                    end
                endcase
            end else;
        end else begin
            ADC_CS_N <= 1'b1;
        end

    always @(posedge Clk or negedge Rst_n)
        if (!Rst_n) begin
            Data      <= 12'd0;
            Conv_Done <= 1'b0;
        end else if (en && SCLK2X && (SCLK_GEN_CNT == 6'd33)) begin
            Data      <= r_data;
            Conv_Done <= 1'b1;
        end else begin
            Data      <= Data;
            Conv_Done <= 1'b0;
        end

    assign ADC_State = ADC_CS_N;

endmodule
