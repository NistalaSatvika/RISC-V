`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 09:35:25 AM
// Design Name: 
// Module Name: data_memory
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


module data_memory(
    input clk,
    input we,
    input [31:0] i_data,
    input [11:0] i_addr,    // same like instr mem 12-2 = 10
    output [31:0] o_data
    );
    
    reg [31:0] memory [0:1023];
    
    integer i;
    initial begin
        for (i=0; i<1024; i=i+1) begin
            memory[i] = 32'h00000000;   // change later
        end
    end       
    
    assign o_data = memory[i_addr[11:2]];
    
    // synchronous writing
    always @(posedge clk) begin
        if (we) begin
            memory[i_addr[11:2]] <= i_data;
        end
    end
      
endmodule
