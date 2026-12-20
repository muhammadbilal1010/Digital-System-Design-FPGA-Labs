module half_adder(Carry, Sum, A, B);
    input A, B;
    output Carry, Sum;

    xor(Sum, A, B);
    and(Carry, A, B);
endmodule
