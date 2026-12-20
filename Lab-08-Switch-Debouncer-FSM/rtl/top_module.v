`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:24:09 04/22/2026 
// Design Name: 
// Module Name:    top_module 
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

module top_module(
    input clk,
    input rst,
    input btn,
    output [6:0] seg
);

    wire [3:0] counter_out;

    counter_module CM (
        .clk(clk),
        .rst(rst),
        .btn(btn),
        .counter(counter_out)
    );

    bcd_to_7seg DEC (
        .bcd(counter_out),
        .seg(seg)
    );

endmodule
