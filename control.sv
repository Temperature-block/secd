`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 16:02:43
// Design Name: 
// Module Name: control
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


module control #(
    parameter NUMREGS = 8,
    parameter PORTS = 2,
    parameter DATWIDTH = 32
) (
      output w_en [PORTS-1:0],
      output [NUMREGS-1:0] addr [PORTS-1:0],
      output r_en [PORTS-1:0],
      output [DATWIDTH-1:0] w_dat [PORTS-1:0],
      input reg [DATWIDTH-1:0] r_dat [PORTS-1:0],
      input clk,
      input reset
);
     typedef enum states [2:0]{} state_t;
     
     always_ff @(posedge clk or negedge reset) begin
     end
endmodule
