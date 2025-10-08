`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/07/2025 04:32:23 PM
// Design Name: 
// Module Name: exponent_encoder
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


module exponent_encoder #(
    parameter MANTISSA_WIDTH = 5,
    parameter EXPONENT_WIDTH = 3
) (
    input wire[((2**EXPONENT_WIDTH)-1)+MANTISSA_WIDTH-1:0] in,
    output reg[EXPONENT_WIDTH-1:0] out
);

    /*
     * This beautiful grossness allows us to adapt this function to any float size. It works by looking for the first one that is outside
     * of the original mantissa width to determine the desired exponent.
     */
    integer index;
    integer done;
    always @(*) begin
        out = 0;
        done = 0;
        /*
         * Loop starting from MSB of array and go down until right before mantissa.  
         */
        for (index = (((2**EXPONENT_WIDTH)-1)+MANTISSA_WIDTH-1) ; index >= MANTISSA_WIDTH ; index = index - 1) begin
            if (!done && (in[index] == 1'b1)) begin
                /*
                 * Example:
                 * If we first see a one at the very first index, index 11, we know that our exponent needs to be 7.
                 * => index - MANTISSA_WIDTH + 1 = 11 - 5 + 1 = 7, which is what we expect our exponent to be in binaray.
                 */
                out = index - MANTISSA_WIDTH + 1;
                done = 1;
            end
        end
    end
endmodule