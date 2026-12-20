`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   23:46:54 03/24/2026
// Design Name:   booth_4bit
// Module Name:   tb_booth_multiplier.v
// Project Name:  lab04
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: booth_4bit
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

`timescale 1ns / 1ps

module tb_booth_multiplier;

    reg signed [3:0] x;
    reg signed [3:0] y;
    wire signed [7:0] P;

    booth_4bit uut (
        .P(P),
        .x(x),
        .y(y)
    );

    initial begin

        x = 0; 
        y = 0;

        #100 x = 4'd3;  y = 4'd2;
        #100 x = 4'd5;  y = 4'd3;
        #100 x = -4'd3; y = 4'd2;
        #100 x = 4'd3;  y = -4'd2;
        #100 x = -4'd3; y = -4'd2;

        #100 $stop;  

    end

endmodule
