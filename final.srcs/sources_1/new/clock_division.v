`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 12:19:11 PM
// Design Name: 
// Module Name: clock_division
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


module clock_division#(parameter scalar = 16)(
    input clk, reset,
    output reg [1:0] out = 2'b00
    );
    
    reg [31:0] count = 32'd0;
    
    always @(posedge clk) begin
        if (reset) begin
            count <= 32'd0;
            out <= 2'b00;
        end else if (count == scalar - 1) begin
            count <= 32'd0;
            out <= out + 2'd1;
        end else begin
            count <= count + 32'd1;
        end
     end
endmodule