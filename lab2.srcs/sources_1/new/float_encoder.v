`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/07/2025 02:22:35 PM
// Design Name: 
// Module Name: float_encoder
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


module float_encoder #(
    parameter MANTISSA_WIDTH = 5,
    parameter EXPONENT_WIDTH = 3
)(
    input wire[((2**EXPONENT_WIDTH)-1)+MANTISSA_WIDTH-1:0] in,
    output wire[EXPONENT_WIDTH+MANTISSA_WIDTH-1:0] out
);
    wire[EXPONENT_WIDTH-1:0] exponent;
    wire[MANTISSA_WIDTH-1:0] mantissa;
    
    exponent_encoder #(.MANTISSA_WIDTH(MANTISSA_WIDTH), .EXPONENT_WIDTH(EXPONENT_WIDTH)) get_exponent (
        .in(in),
        .out(exponent)
    );
    
    assign mantissa = in[exponent+:MANTISSA_WIDTH];
    
    assign out = {exponent, mantissa};
endmodule
