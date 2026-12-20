
module full_adder(Carry ,Sum,A,B,C);
input A,B,C;
output Carry,Sum;
wire C1,S1,C2;
half_adder HA1(C1,S1,A,B);
half_adder HA2(C2,Sum,S1,C);
assign Carry=C1|C2;
endmodule