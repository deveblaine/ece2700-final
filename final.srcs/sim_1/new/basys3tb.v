`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 05:16:16 PM
// Design Name: 
// Module Name: basys3tb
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


module basys3tb();
    reg clk = 0; 
    reg sbtnL = 0; 
    reg sbtnC = 0; 
    reg sbtnR = 0; 
    wire [6:0] seg; 
    wire [3:0] an; 
    wire [7:0] rand_num;
    wire [7:0] count;
    wire new_seed, new_num, reset;
    
    basys3_top dut( 
        .clk(clk), 
        .sbtnL(sbtnL), 
        .sbtnC(sbtnC), 
        .sbtnR(sbtnR), 
        .seg(seg), 
        .an(an) 
    );
    
    assign rand_num= dut.rand_num;
    assign count = dut.count;
    assign new_seed = dut.new_seed;
    assign new_num = dut.new_num;
    assign reset = dut.reset;
    
    always #5 clk = ~clk; 

    initial begin 
        #20; 
        sbtnC = 1; 
        #100; 
        sbtnC = 0; 
        #370; 
        sbtnL = 1; 
        #100; 
        sbtnL = 0; 
        #2100000; 
        sbtnR = 1; 
        #100; 
        sbtnR = 0; 
        #2100000; 
        sbtnR = 1; 
        #2100000; 
        sbtnR = 0; 
        #2100000; 
        sbtnR = 1; 
        #100; 
        sbtnR = 0; 
        #2100000; 
        sbtnC = 1; 
        #100; 
        sbtnC = 0; 
        #2100000; 
        $finish; 
    end 
endmodule 