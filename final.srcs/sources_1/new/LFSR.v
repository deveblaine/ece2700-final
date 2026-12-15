`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 01:55:32 PM
// Design Name: 
// Module Name: LFSR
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


module LFSR(
    input  wire [7:0] seed,
    input  wire new_seed, new_num, reset, clk,
    output reg  [7:0] num
);
    wire feedback = num[7] ^ num[5] ^ num[4] ^ num[3];

    always @(posedge clk) begin
        if (reset) begin    
            num <= 8'hFF;
        end else if (new_seed) begin
            num <= (seed == 8'b0) ? 8'hFF : seed;
        end else if (new_num) begin
            num <= {num[6:0], feedback};
        end
    end
endmodule
