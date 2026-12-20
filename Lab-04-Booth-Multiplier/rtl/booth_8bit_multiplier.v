module booth_8bit_multiplier(P, x, y);
    input signed [7:0] x, y;   // multiplicand, multiplier
    output signed [15:0] P;

    reg signed [7:0] A;
    reg signed [7:0] Q;
    reg Q_1;
    reg signed [7:0] M;
    integer i;

    always @(*) begin
        A = 0;
        Q = y;
        M = x;
        Q_1 = 0;

        for(i = 0; i < 8; i = i + 1) begin
            // Booth logic
            if (Q[0] == 0 && Q_1 == 1)
                A = A + M;
            else if (Q[0] == 1 && Q_1 == 0)
                A = A - M;

            // arithmetic right shift {A,Q,Q_1}
            Q_1 = Q[0];
            Q   = {A[0], Q[7:1]};
            A   = {A[7], A[7:1]};
        end
    end

    assign P = {A, Q};
endmodule
