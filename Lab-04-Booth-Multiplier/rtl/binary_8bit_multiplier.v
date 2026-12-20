module binary_8bit_multiplier(P, x, y);
    input [7:0] x, y;         // multiplicand, multiplier
    output [15:0] P;

    reg [15:0] product;
    integer i;

    always @(*) begin
        product = 0;
        for(i = 0; i < 8; i = i + 1) begin
            if (y[i])
                product = product + (x << i);
        end
    end

    assign P = product;
endmodule
