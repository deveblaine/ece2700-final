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
    input clk,
    input [7:0] sw,
    output [6:0] seg,
    output [3:0] all
    );
    
    wire [1:0] select;
    wire [3:0] select_int;
    wire [6:0] decoded_segments;
    
    clock_division #(.scalar(scalar)) Div1(
       .clk(clk),
       .out(select)
    );
    
    four_to_one mux(
        .all({a, b, c, d})
    );
    
    decoded_segment Dec1(
        .in(select_int),
        .out(decoded_segments),
        .decoder_out()
    );
    
    assign seg = ~decoded_segments;
    assign all = select ? 4'b1101 : 4'b1110;
    
endmodule
