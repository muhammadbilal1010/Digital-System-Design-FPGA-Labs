`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:21:13 05/06/2026 
// Design Name: 
// Module Name:    top 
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
module Top_module(
    input clk,
    input [1:0] opcode,
    output [4:0] sum
);

wire [3:0] A;
wire [3:0] B;

pre_lab b1(
    .clka(clk),                       // input clock
    .addra(12'b0000_0000_0011),       // address
    .douta(A)                         // output A
);

pre_lab b2(
    .clka(clk),                       // input clock
    .addra(12'b0000_0000_0010),       // address
    .douta(B)
);	                                   // output B
aluu A1(
    .opcode(opcode),
    .A(A),
    .B(B),
    .Sum(sum)
);

endmodule
