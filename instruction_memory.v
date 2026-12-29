`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/28/2026 11:07:16 PM
// Design Name: 
// Module Name: instruction_memory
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


module instruction_memory(
    input wire [11:0] i_addr,    // 2 bits will be dropped, so 12 - 2 = 10
    output reg [31:0] o_instr   // instr
    );
    
    reg [31:0] memory [0:1023];
    
    initial begin
        memory[0] = 32'h00000000;   // chnage later
        memory[1] = 32'h00000000;
        memory[2] = 32'h00000000;
        memory[3] = 32'h00000000;
    end
    
    always @(*) begin
        o_instr = {memory[i_addr[11:2]]};
    end
        
endmodule
