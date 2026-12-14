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
    input  wire btn, reset,
    output reg  [7:0] num
);
    wire feedback = num[6] ^ num[4] ^ num[1];

    always @(posedge btn or negedge reset) begin
        if (!reset) begin
            num <= (seed == 8'b0) ? 8'hFF : seed;
        end else begin
            num <= {num[6:0], feedback};
        end
    end

endmodule
