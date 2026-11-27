`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.11.2026 14:00:42
// Design Name: 
// Module Name: regs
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

module regs #(
    parameter NUMREGS = 8,
    parameter PORTS = 2,
    parameter DATWIDTH = 32
) (
      input w_en [PORTS-1:0],
      input [NUMREGS-1:0] addr [PORTS-1:0],
      input r_en [PORTS-1:0],
      input [DATWIDTH-1:0] w_dat [PORTS-1:0],
      output reg [DATWIDTH-1:0] r_dat [PORTS-1:0],
      input clk,
      input reset
    );
        
    reg  [DATWIDTH:0] registers [NUMREGS-1:0];
    
    integer i;
    integer j;
    integer k;  
      

    always_ff @(posedge clk or negedge reset) begin
         if (!reset) begin
          for (i = 0; i < NUMREGS; i = i + 1)
            registers[i] <= 32'b0;
          for (j= 0;j < PORTS; j = j + 1)  
              r_dat[j] <= 31'd0;
        end
        
        for (k = 0; k < PORTS; k = k + 1) begin
             if (w_en[k]) begin
                 registers[addr[k]] <= w_dat[k];
             end
             
             else if (r_en[k]) begin
                 r_dat[k] <= registers[addr[k]];
             end
     end
         
    end
    
endmodule
