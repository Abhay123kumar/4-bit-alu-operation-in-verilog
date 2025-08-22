`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 22.08.2025 16:31:56
// Design Name: 
// Module Name: alu_4_bit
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
`timescale 1ns / 1ps

module alu_4_bit(
    input [3:0] a,
    input [3:0] b,
    input [1:0] select_line,
    output reg [3:0] result,
    output reg zero
    );
    always @(*)
    begin 
    case(select_line)
        
        2'b00:result=a&b;
        2'b01:result=a|b;
        2'b10:result=a+b;
        2'b11:result=a-b;
        default:result=4'b0000;
        
        
    endcase 
    zero=(result==4'b0000);
    end 
    
      
    
endmodule





