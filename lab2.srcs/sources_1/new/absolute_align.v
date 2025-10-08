`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/07/2025 02:00:48 PM
// Design Name: 
// Module Name: absolute_align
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


module absolute_align #(
    parameter MANTISSA_WIDTH = 5,
    parameter EXPONENT_WIDTH = 3
)(
    input wire[EXPONENT_WIDTH+MANTISSA_WIDTH-1:0] in,
    /*
     * You end up with very large output for some floats with absolute align approach. But it works for 8bit floating point perfectly fine.
     */
    output wire[((2**EXPONENT_WIDTH)-1)+MANTISSA_WIDTH-1:0] out
);
    wire[MANTISSA_WIDTH-1:0] mantissa;
    wire[EXPONENT_WIDTH-1:0] exponent;
    wire[((2**EXPONENT_WIDTH)-1)+MANTISSA_WIDTH-1:0] absolute_mantissa;
    
    assign {exponent, mantissa} = in;
    /*
     * Pad such that we have enough space in the absolute mantissa.
     */
    assign absolute_mantissa = {{((2**EXPONENT_WIDTH)-1){1'b0}}, mantissa};
    
    shifter #(.IN_WIDTH(((2**EXPONENT_WIDTH)-1)+MANTISSA_WIDTH), .SHIFT_WIDTH(EXPONENT_WIDTH), .DIRECTION(0)) shift_mantissa (
        .in(absolute_mantissa),
        .shift(exponent),
        .out(out)
    );
endmodule
