`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2026 11:50:39
// Design Name: 
// Module Name: ruletrigger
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


module ruletrigger(
       input [31:0] s_len,e_len,c_len,d_len,
       input clk,
       output reg [7:0] rule
    );
    
    always_ff @(posedge clk) begin
    
           if(s_len == 32'd1 && d_len == 32'd0)
              begin
               rule <= 8'd0;
              end
              
           else if(s_len == 32'd1 && d_len == 32'd3)
              begin
               rule <= 8'd1;
              end   
    end
endmodule
