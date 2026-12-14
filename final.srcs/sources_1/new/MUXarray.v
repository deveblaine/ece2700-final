`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 12:32:23 PM
// Design Name: 
// Module Name: MUXarray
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


module MUXarray #(parameter SIZE = 8)(a, b, sel, o);

    input [SIZE-1:0] a, b;
    input sel;
    output [SIZE-1:0] o;

    generate genvar i;
        for (i = 0; i < SIZE; i = i + 1)
            begin
                TwoToOneMux arg(
                    .sel(sel),
                    .i0(a[i]),
                    .i1(b[i]),
                    .out(o[i])
                );
            end
    endgenerate
    
endmodule
