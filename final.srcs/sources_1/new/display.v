`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 12:12:38 PM
// Design Name: 
// Module Name: display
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


module display#(parameter scalar = 50000)(
    input clk, reset,
    input [7:0] numnum,
    output [6:0] seg,
    output reg [3:0] all
    );
    
    wire [1:0] select;
    wire [3:0] select_int;
    wire [6:0] decoded_segments;
    wire  [3:0] hundreds, tens, ones;
    wire thousands = 4'b0000;
    
    clock_division #(.scalar(scalar)) Div1(
       .clk(clk),
       .reset(reset),
       .out(select)
    );
    
    bianary2decimal conv(
        .num(numnum),
        .ones(ones),
        .tens(tens),
        .hundreds(hundreds)
    );
    
    four_to_one mux(
        .sel(select),
        .a(ones),
        .b(tens),
        .c(hundreds),
        .d(4'b0000),
        .out(select_int)
    );
    
    decoded_segment Dec1(
        .in(select_int),
        .out(decoded_segments),
        .decoder_out()
    );
    
    assign seg = ~decoded_segments;
    always @(*) begin  
        case (select)
            2'b00: all = 4'b1110;
            2'b01: all = 4'b1101;
            2'b10: all = 4'b1011;
            2'b11: all = 4'b1111;
            default: all = 4'b1111;
        endcase
    end
endmodule
