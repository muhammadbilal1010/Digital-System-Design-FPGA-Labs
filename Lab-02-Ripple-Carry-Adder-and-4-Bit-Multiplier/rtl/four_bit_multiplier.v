module multiplier_4bit(P, x, y);
input [3:0] x, y;
output [7:0] P;
wire m0,m1,m2,m3,m4,m5,m6,m7,m8,m9,m10,m11,m12,m13,m14,m15,m16,m17,m18;
assign m0 = x[0] & y[0];
assign m1 = x[1] & y[0];
assign m2 = x[2] & y[0];
assign m3 = x[3] & y[0];
assign m4 = x[0] & y[1];
assign m5 = x[1] & y[1];
assign m6 = x[2] & y[1];
assign m7 = x[3] & y[1];
assign m8 = x[0] & y[2];
assign m9 = x[1] & y[2];
assign m10 = x[2] & y[2];
assign m11 = x[3] & y[2];
assign m12 = x[0] & y[3];
assign m13 = x[1] & y[3];
assign m14 = x[2] & y[3];
assign m15 = x[3] & y[3];
// Stage 1
wire s0,s1,s2,s3,c; 
full_adder FA0(c, s0, m1, m4, 1'b0);
full_adder FA1(c, s1, m2, m5, c);
full_adder FA2(c, s2, m3, m6, c);
full_adder FA3(c, s3, 1'b0, m7, c);
// Stage 2
wire s4,s5,s6,s7, c2;
full_adder FA4(c2, s4, s1, m8, 1'b0);
full_adder FA5(c2, s5, s2, m9, c2);
full_adder FA6(c2, s6, s3, m10, c2);
full_adder FA7(c2, s7, c, m11, c2);
// Stage 3
wire s8,s9,s10,s11,c3;
full_adder FA8(c3, s8, s4, m12, 1'b0);
full_adder FA9(c3, s9, s5, m13, c3);
full_adder FA10(c3, s10, s6, m14, c3);
full_adder FA11(c3, s11, s7, m15, c3);

// outputs
assign P[0] = m0;
assign P[1] = s0;
assign P[2] = s4;
assign P[3] = s8;
assign P[4] = s9;
assign P[5] = s10;
assign P[6] = s11;
assign P[7] = c3;

endmodule
