module dataflow_bolean_expression(X,Y,Z,F);

input X,Y,Z;
output F;
wire a ,b ,c ,d;

assign b = ~X;
assign c = b & X;
assign d = Y & Z;
assign a = X | c;
assign F = a | d;

endmodule

