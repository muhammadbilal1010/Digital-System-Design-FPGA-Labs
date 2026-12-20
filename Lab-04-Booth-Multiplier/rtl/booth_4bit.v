module booth_4bit(P, x, y);
input [3:0] x, y;   // x = multiplicand, y = multiplier
output [7:0] P;

reg [3:0] A;
reg [3:0] Q;
reg Q_1;
reg [3:0] M;

integer i;

always @(*) begin

    A = 4'b0000;
    Q = y;
    M = x;
    Q_1 = 1'b0;

    for(i = 0; i < 4; i = i + 1) begin

        // Booth 
        if (Q[0] == 1'b0 && Q_1 == 1'b1)
            A = A + M;

        else if (Q[0] == 1'b1 && Q_1 == 1'b0)
            A = A - M;

        Q_1 = Q[0];
        Q   = {A[0], Q[3:1]};
        A   = {A[3], A[3:1]};

    end

end

assign P = {A, Q};

endmodule
