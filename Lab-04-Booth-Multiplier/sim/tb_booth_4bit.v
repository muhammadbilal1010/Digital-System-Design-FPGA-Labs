`timescale 1ns/1ps

module tb_booth_4bit;

reg [3:0] x, y;
wire [7:0] P;

booth_4bit uut (P, x, y);

initial begin

    x = 0; y = 0;
    #10 x = 4'd3;  y = 4'd2;   // 3 * 2 = 6
    #10 x = 4'd5;  y = 4'd3;   // 5 * 3 = 15
    #10 x = -4'd3; y = 4'd2;   // -3 * 2 = -6
    

    #20 $stop;

end

endmodule
