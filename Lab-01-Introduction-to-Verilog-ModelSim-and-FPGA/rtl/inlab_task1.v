module bolean_expression(X,Y,Z,F);

input X,Y,Z;
output F;
wire a ,b ,c ,d;
not(b,X);
and(c,b,X);
and(d,Y,Z);
or(a,X,c);
or(F,a,d);

endmodule


