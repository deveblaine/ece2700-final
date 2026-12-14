`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/14/2026 12:12:13 PM
// Design Name: 
// Module Name: steady_button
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


module steady_button(
    input clk, reset, load,
    output wire btn_pressed
    );
    
    reg load_meta, load_sync, load_prev; 

    always @(posedge clk) begin
        if (reset) begin
            load_meta <= 1'b0;
            load_sync <= 1'b0;
            load_prev <= 1'b0;
        end else begin
            load_meta <= load;
            load_sync <= load_meta;
            load_prev <= load_sync;
        end
    end
    
    assign btn_pressed = load_sync & ~load_prev;
    
endmodule
