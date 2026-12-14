`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 12:11:51 PM
// Design Name: 
// Module Name: eight_bit_storage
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


module eight_bit_storage(
    input wire clk, reset,
    input [7:0] d,
    output [7:0] q
    );
    
    DFF q0();
    DFF q1();
    DFF q2();
    DFF q3();
    DFF q4();
    DFF q5();
    DFF q6();
    DFF q7();
    DFF q8();
    
endmodule
