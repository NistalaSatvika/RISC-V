`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 11:44:28 AM
// Design Name: 
// Module Name: register_file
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


module register_file(
    input clk,
    input reset,
    input we,
    input [31:0] i_wr_data,
    input [4:0] i_rd_addr,
    input [4:0] i_rs1_addr,
    input [4:0] i_rs2_addr,
    output [31:0] o_rs1,
    output [31:0] o_rs2
    );
    
    reg [31:0] register [0:31];
    
    integer i;
    initial begin
        for (i=0; i<32; i=i+1) begin
            register[i] = 32'h00000000;
        end
    end
    
    // read
    assign o_rs1 = (i_rs1_addr == 5'd0)? 32'h00000000: register[i_rs1_addr];
    assign o_rs2 = (i_rs2_addr == 5'd0)? 32'h00000000: register[i_rs2_addr];
    
    // synchronour write
    always @(posedge clk) begin
        if (reset) begin
            for (i=0; i<32; i=i+1) begin
                register[i] <= 32'h00000000;
            end
        end
        else if (we && (i_rd_addr != 5'd0)) begin
            register[i_rd_addr] <= i_wr_data;
        end
    end
    
endmodule
