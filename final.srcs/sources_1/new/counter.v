`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 12:11:23 PM
// Design Name: 
// Module Name: counter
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


module counter(
    input wire clk, reset,
    output reg [7:0] count
    );
    integer temp;
    always@(posedge clk or negedge reset)begin    
        if (!reset) begin
            count <= 8'b00000000;
        end else if (count == 8'b11111111) begin
            count <= 8'b00000000;
        end else begin
            count <= count + 8'b00000001;
        end
    end
endmodule
