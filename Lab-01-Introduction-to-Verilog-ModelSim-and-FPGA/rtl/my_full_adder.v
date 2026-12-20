`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    22:24:24 02/17/2026 
// Design Name: 
// Module Name:    my_full_adder 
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
module my_full_adder(A,B,C,SUM,CARRY);
input A,B,C;
output SUM,CARRY;
wire D,E,F,G,H;
xor(D,A,B);
xor(SUM,D,C);

and(E,A,B);
and(F,B,C);
and(G,A,C);

or(H,E,F);
or(CARRY,H,G);

endmodule
