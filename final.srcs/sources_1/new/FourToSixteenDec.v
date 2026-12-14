`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 12:30:52 PM
// Design Name: 
// Module Name: FourToSixteenDec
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


module FourToSixteenDec(
    input [3:0] d,
    input en,
    output [15:0] o
    );
    
    wire en0, en1;
    assign en0 = ~d[3]&en;
    assign en1 = d[3]&en;
    
    ThreeToEightDec Dec1(
        .d0(d[0]),
        .d1(d[1]),
        .d2(d[2]),
        .en(en0),
        .o(o[7:0])
    );
    
    ThreeToEightDec Dec2(
        .d0(d[0]),
        .d1(d[1]),
        .d2(d[2]),
        .en(en1),
        .o(o[15:8])
    );
    
endmodule
