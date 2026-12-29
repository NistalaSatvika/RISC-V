`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2026 12:49:50 PM
// Design Name: 
// Module Name: alu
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


module alu(
    input [3:0] alu_op,
    input [31:0] a,
    input [31:0] b,
    output reg [31:0] out,
    output o_zero 
    );
    
    // 0 - add
    // 1 - sub
    // 2 - bitwise AND
    // 3 - bitwise OR
    // 4 - bitwise XOR
    // 5 - Set less than (signed)
    // 6 - Set less than (unsigned)
    // 7 - left shift
    // 8 - rigght dhift
    // 9 - arithmetic shift (sign bit is kept constant) 
    
    always @(*) begin
        case (alu_op)
            4'd0: out = a + b;
            4'd1: out = a - b;
            4'd2: out = a & b;
            4'd3: out = a | b;
            4'd4: out = a ^ b;
            4'd5: out = ($signed(a) < $signed(b))? 32'd1: 32'd0;
            4'd6: out = (a < b)? 32'd1: 32'd0;
            4'd7: out = a << b[4:0];
            4'd8: out = a >> b[4:0];
            4'd9: out = $signed(a) >>> b[4:0];  // arithmetic shift means keep the sign bit as it is ans shift
            default: out = 32'h00000000;
        endcase
    end
    
    assign o_zero = (out == 32'h00000000);  // just a flag if out is 0
    
endmodule
