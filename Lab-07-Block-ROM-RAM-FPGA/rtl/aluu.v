`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:04:07 05/06/2026 
// Design Name: 
// Module Name:    aluu 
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
module aluu(
    input [1:0] opcode,
    input [3:0] A,
    input [3:0] B,
    output reg [4:0] Sum
);

always @(*) begin
    case(opcode)
        2'b00: Sum <= A + B;
        2'b01: Sum <= A - B;
        2'b10: Sum <= A & B;
        2'b11: Sum <= A | B;
        default: Sum <= 5'bxxxxx;
    endcase
end

endmodule
