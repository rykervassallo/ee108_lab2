`timescale 1ns/1ps
module encode_float_tb (

);
    reg[11:0] in;
    reg[7:0] expected;
    wire[7:0] out;
    
    float_encoder #() dut (
        .in(in),
        .out(out)
    );

    initial begin
        // Basic test case #1
        expected = 8'b00000110;
        in = 12'b000000000110;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        expected = 8'b00001100;
        in = 12'b000000001100;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        expected = 8'b00011000;
        in = 12'b000000011000;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        expected = 8'b10111000;
        in = 12'b001100000000;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        expected = 8'b11111111;
        in = 12'b111110000000;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        expected = 8'b11111111;
        in = 12'b111111111111;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        expected = 8'b00000000;
        in = 12'b000000000000;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        expected = 8'b11110101;
        in = 12'b101010100000;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        expected = 8'b11011010;
        in = 12'b011010100000;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
    end
endmodule
