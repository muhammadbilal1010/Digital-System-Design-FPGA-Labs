`timescale 1ns/1ps

module tb_multiplier_4bit;

    // Inputs
    reg [3:0] x;
    reg [3:0] y;

    // Output
    wire [7:0] P;

    // Instantiate the multiplier
    multiplier_4bit uut (
        .P(P),
        .x(x),
        .y(y)
    );

    initial begin
        // Apply test vectors
        x = 4'b0000; y = 4'b0000; #10;
        x = 4'b0001; y = 4'b0011; #10;
        x = 4'b0101; y = 4'b0010; #10;
        x = 4'b1111; y = 4'b1111; #10;
        x = 4'b1010; y = 4'b0101; #10;

        $stop; // Stop simulation
    end

endmodule
