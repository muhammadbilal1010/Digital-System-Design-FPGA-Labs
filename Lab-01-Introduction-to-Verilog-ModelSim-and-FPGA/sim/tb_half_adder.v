`timescale 1ns/1ps

module tb_half_adder;

    reg A, B;
    wire Carry, Sum;

    // Instantiate the actual half-adder module
    half_adder uut (
        .A(A),
        .B(B),
        .Sum(Sum),
        .Carry(Carry)
    );

    initial begin
        $monitor("A=%b B=%b | Sum=%b Carry=%b", A, B, S, C);

        A = 0; B = 0; #100;
        A = 0; B = 1; #100;
        A = 1; B = 0; #100;
        A = 1; B = 1; #100;

        $stop;
    end

endmodule

