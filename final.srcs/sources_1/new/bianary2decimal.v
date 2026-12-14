`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 04:29:25 PM
// Design Name: 
// Module Name: bianary2decimal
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


module bianary2decimal(
    input  wire [7:0] num,
    output reg  [3:0] hundreds, tens, ones
);

    integer i;
    always @(*) begin
        hundreds = 4'd0;
        tens     = 4'd0;
        ones     = 4'd0;
        for (i = 7; i >= 0; i = i - 1) begin
            if (hundreds >= 4'd5)hundreds = hundreds + 4'd3;
            if (tens >= 4'd5)tens = tens + 4'd3;
            if (ones >= 4'd5)ones = ones + 4'd3;
            hundreds = {hundreds[2:0], tens[3]};
            tens = {tens[2:0], ones[3]};
            ones = {ones[2:0], num[i]};
        end
    end

endmodule
