module float_add (
    input wire [7:0] aIn,
    input wire [7:0] bIn,
    output reg [7:0] result
);
    
    wire[11:0] absolute_float_a;
    wire[11:0] absolute_float_b;
    wire[12:0] absolute_sum;
    wire[11:0] truncated_sum;
    wire[7:0] encoded;
    
    absolute_align #(.MANTISSA_WIDTH(5), .EXPONENT_WIDTH(3)) align_float_a (
        .in(aIn),
        .out(absolute_float_a)
    );
    
    absolute_align #(.MANTISSA_WIDTH(5), .EXPONENT_WIDTH(3)) align_float_b (
        .in(bIn),
        .out(absolute_float_b)
    );
    
    assign absolute_sum = absolute_float_a + absolute_float_b;
    
    assign truncated_sum = absolute_sum[11:0];
    
    float_encoder #(.MANTISSA_WIDTH(5), .EXPONENT_WIDTH(3)) encode_exponent (
        .in(truncated_sum),
        .out(encoded)
    );
        
    always @(*) begin
        if (absolute_sum[12] == 1'b1) result = 8'b11111111;
        else result = encoded;
    end
endmodule