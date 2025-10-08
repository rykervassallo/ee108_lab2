`timescale 1ns/1ps
module absolute_align_tb (

);

    reg [7:0] in;
    reg [11:0] expected;
    wire [11:0] out;
    absolute_align #() dut (
        .in(in),
        .out(out)
    );

    initial begin
        // Basic test case #1
        in = 8'b00000110;
        expected = 12'b000000000110;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        in = 8'b00100110;
        expected = 12'b000000001100;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        in = 8'b01000110;
        expected = 12'b000000011000;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        in = 8'b11100110;
        expected = 12'b001100000000;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
        
        in = 8'b11111111;
        expected = 12'b111110000000;
        #5
        $display("%b -> %b, expected %b", in, out, expected);
    end
endmodule
