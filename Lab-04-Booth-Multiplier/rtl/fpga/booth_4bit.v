`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:44:06 03/24/2026 
// Design Name: 
// Module Name:    booth_4bit 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:39:57 03/24/2026 
// Design Name: 
// Module Name:    booth_multplier 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:09:38 03/24/2026 
// Design Name: 
// Module Name:    booth_multplier 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module booth_4bit(P, x, y);

input signed [3:0] x, y;
output signed [7:0] P;

reg signed [3:0] A;
reg signed [3:0] Q;
reg Q_1;
reg signed [3:0] M;

integer i;

always @(*) begin

    A = 0;
    Q = y;
    M = x;
    Q_1 = 0;

    for(i = 0; i < 4; i = i + 1) begin

        if (Q[0] == 0 && Q_1 == 1)
            A = A + M;

        else if (Q[0] == 1 && Q_1 == 0)
            A = A - M;

        Q_1 = Q[0];
        Q   = {A[0], Q[3:1]};
        A   = {A[3], A[3:1]};

    end

end

assign P = {A, Q};

endmodule

