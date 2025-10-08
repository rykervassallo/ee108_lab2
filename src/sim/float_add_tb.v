`timescale 1ns/1ps
module float_add_tb (

);

    reg [7:0] inA;
    reg [7:0] inB;
    reg [7:0] expected;
    wire [7:0] out;  
    float_add dut (.aIn(inA), .bIn(inB), .result(out));

    initial begin
        // Basic test case #1
        inA = 8'b00000110;
        inB = 8'b00000110;
        expected = 8'b00001100;
        #5
        $display("%b + %b -> %b, expected %b", inA, inB, out, expected);

        inA = 8'b00000001;
        inB = 8'b00000001;
        expected = 8'b00000010;
        #5
        $display("%b + %b -> %b, expected %b", inA, inB, out, expected);

        inA = 8'b00010000;
        inB = 8'b00010000;
        expected = 8'b00110000;
        #5
        $display("%b + %b -> %b, expected %b", inA, inB, out, expected);
        
        inA = 8'b11010001;
        inB = 8'b11010010;
        expected = 8'b11110001;
        #5
        $display("%b + %b -> %b, expected %b", inA, inB, out, expected);
        
        inA = 8'b00010001;
        inB = 8'b11010010;
        expected = 8'b11010010;
        #5
        $display("%b + %b -> %b, expected %b", inA, inB, out, expected);
        
        inA = 8'b00100100;
        inB = 8'b01000100;
        expected = 8'b00011000;
        #5
        $display("%b + %b -> %b, expected %b", inA, inB, out, expected);
        
        inA = 8'b01000100;
        inB = 8'b10000100;
        expected = 8'b01010100;
        #5
        $display("%b + %b -> %b, expected %b", inA, inB, out, expected);
    end
endmodule
