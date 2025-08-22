module alu_4_bit_tb();
    reg [3:0] a;
    reg [3:0] b;
    reg [1:0] select_line;
    wire [3:0] result;
    wire zero;
    
    alu_4_bit uut(.a(a),.b(b),.select_line(select_line),.result(result),.zero(zero));
    
    initial begin
        // Test AND
        a = 4'b1001; b = 4'b0011; select_line = 2'b00; #100;
        
        // Test OR
        a = 4'b1001; b = 4'b0011; select_line = 2'b01; #100;
        
        // Test ADD
        a = 4'b0101; b = 4'b0011; select_line = 2'b10; #100;
        
        // Test SUB
        a = 4'b0110; b = 4'b0011; select_line = 2'b11; #100;
        
        // Test SUB = 0
        a = 4'b0011; b = 4'b0011; select_line = 2'b11; #100;
    end
endmodule
