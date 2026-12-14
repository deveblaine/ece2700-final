`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 12:31:31 PM
// Design Name: 
// Module Name: ThreeToEightDec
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


module ThreeToEightDec(
    input en, d0, d1, d2, d3,
    output [7:0] o
    );
    
    assign o[0] = en & ((~d2) & (~d1) & (~d0));
    assign o[1] = en & ((~d2) & (~d1) & (d0));
    assign o[2] = en & ((~d2) & (d1) & (~d0));
    assign o[3] = en & ((~d2) & (d1) & (d0));
    assign o[4] = en & ((d2) & (~d1) & (~d0));
    assign o[5] = en & ((d2) & (~d1) & (d0));
    assign o[6] = en & ((d2) & (d1) & (~d0));
    assign o[7] = en & ((d2) & (d1) & (d0));
    
endmodule