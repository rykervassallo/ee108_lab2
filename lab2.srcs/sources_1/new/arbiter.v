`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/07/2025 02:26:29 PM
// Design Name: 
// Module Name: arbiter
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

module arbiter #(
    parameter IN_WIDTH = 8
)(
    input wire [IN_WIDTH-1:0] in,
    output reg [IN_WIDTH-1: 0] out
);

    integer index;
    integer done = 0;
    always @(*) begin 
        out = 0;
        for (index = 0 ; index < IN_WIDTH ; index = index + 1) begin
            if (!done && in[index]) begin
                out[index] = 1'b1;
                done = 1;
            end
        end
    end
endmodule