`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 12:29:12 PM
// Design Name: 
// Module Name: decoded_segment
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


module decoded_segment(in, out, decoder_out);
    input [3:0] in;
    output [6:0] out;
    output [15:0] decoder_out;
    
    FourToSixteenDec Dec(
        .d(in),
        .en(1'b1),
        .o(decoder_out)
    );
    
    reg [15:0] a = 16'hD7ED;
    reg [15:0] b = 16'h279F;
    reg [15:0] c = 16'h2FFB;
    reg [15:0] de = 16'h7B6D;
    reg [15:0] e = 16'hFD45;
    reg [15:0] f = 16'hDF71;
    reg [15:0] g = 16'hEF7C;
    
    assign out[0] = | (decoder_out & a);
    assign out[1] = | (decoder_out & b);
    assign out[2] = | (decoder_out & c);
    assign out[3] = | (decoder_out & de);
    assign out[4] = | (decoder_out & e);
    assign out[5] = | (decoder_out & f);
    assign out[6] = | (decoder_out & g);
    
endmodule
