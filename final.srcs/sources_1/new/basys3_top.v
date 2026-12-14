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
    
    reg [7:0] seed, rand_num;
    wire new_seed, new_num;
    
    counter counte(
        .reset(reset),
        .clk(clk),
        .seed(count)
    );
    
    LFSR lfsr(
        .seed(seed),
        .reset(reset),
        .rand_num(num)
    );
    
    steady_button l(
        .clk(clk),
        .reset(reset),
        .new_seed(btn_pressed),
        .sbtnL(load)
    );
    
    steady_button r(
        .clk(clk),
        .reset(reset),
        .new_num(btn_pressed),
        .sbtnR(load)
    );
    
    steady_button c(
        .clk(clk),
        .reset(reset),
        .reset(btn_pressed),
        .sbtnC(load)
    );
    
    display(
        .clk(clk),
        .seg(seg)
    );
    
endmodule
