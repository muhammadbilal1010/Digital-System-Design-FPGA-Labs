module behavior_bolean_expression(X,Y,Z,F);

input X,Y,Z;
output reg F;
reg a ,b ,c ,d;

always @(*)
begin
    b = ~X;
    c = b & X;
    d = Y & Z;
    a = X | c;
    F = a | d;
end

endmodule

