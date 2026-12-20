module four_bit_adder(Cout ,Sum,A,B,Cin,V);
input [3:0] A,B;
input Cin;
output Cout,V;
output [3:0] Sum;
wire [3:0] B1;
assign B1 = B ^ {4{Cin}};
wire [2:0] Carry;
full_adder FA1(Carry[0],Sum[0],A[0],B1[0],Cin);
full_adder FA2(Carry[1],Sum[1],A[1],B1[1],Carry[0]);
full_adder FA3(Carry[2],Sum[2],A[2],B1[2],Carry[1]);
full_adder FA4(Cout,Sum[3],A[3],B1[3],Carry[2]);
assign V= Carry[2]^Cout;
endmodule
