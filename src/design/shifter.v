module shifter #(
    parameter IN_WIDTH = 8,
    parameter SHIFT_WIDTH = 3,
    parameter DIRECTION = 0
)(
    input wire[IN_WIDTH-1:0] in,
    input wire[SHIFT_WIDTH-1:0] shift,
    output wire[IN_WIDTH-1:0] out
);

    /*
     * Direction 0 is left shift, 1 is right shift.
     * Direction must be specified at compile time. 
     */
    assign out = (DIRECTION == 0) ? in << shift : in >> shift;
endmodule