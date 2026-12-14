`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 02:36:33 PM
// Design Name: 
// Module Name: basys3_top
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


module basys3_top(
    input sbtnL, sbtnC, sbtnR,
    input clk,
    output [6:0] seg,
    output [3:0] an
    );
    
    LFSR lfsr();
    counter count();
    steady_button l();
    steady_button r();
    steady_button c();
    display();
    
endmodule
