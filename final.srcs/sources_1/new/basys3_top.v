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

    wire [7:0] seed, rand_num, count, num;
    wire new_seed, new_num, reset;
    
    assign reset = sbtnC;
    
    counter counte(
        .reset(reset),
        .clk(clk),
        .count(count)
    );
    
    LFSR lfsr(
        .clk(clk),
        .seed(count),
        .reset(reset),
        .num(rand_num),
        .new_seed(new_seed),
        .new_num(new_num)
    );
    
    steady_button l(
        .clk(clk),
        .reset(reset),
        .btn_pressed(new_seed),
        .load(sbtnL)
    );
    
    steady_button r(
        .clk(clk),
        .reset(reset),
        .btn_pressed(new_num),
        .load(sbtnR)
    );
    
    display disp(
        .clk(clk),
        .reset(reset),
        .seg(seg),
        .numnum(rand_num),
        .all(an)
    );
    
endmodule
