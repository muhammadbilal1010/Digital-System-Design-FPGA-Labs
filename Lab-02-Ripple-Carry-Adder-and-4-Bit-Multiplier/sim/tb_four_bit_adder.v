
`timescale 1ns / 1ps

module tb_four_bit_adder;


reg [3:0] A, B; 
reg Cin;

wire Cout, V;
wire [3:0] Sum;

four_bit_adder uut (Cout, Sum, A, B, Cin, V);

initial begin
    A = 15;  B = 10;  Cin = 0; #100; 
    A = 8;  B = 5;  Cin = 0; #100; 
    A = 13; B = 9;  Cin = 1; #100;  
    A = 10; B = 9;  Cin = 1; #100;  
   
    $finish;
end

endmodule