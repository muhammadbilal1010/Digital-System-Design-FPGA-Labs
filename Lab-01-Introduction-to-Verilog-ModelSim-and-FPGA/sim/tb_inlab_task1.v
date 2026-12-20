`timescale 1ns / 1ps

module tb_bolean_expression;

    // Inputs
    reg X;
    reg Y;
    reg Z;
    // Output
    wire F;

    bolean_expression uut (.X(X), .Y(Y), .Z(Z), .F(F));

    initial begin
     
        X = 0; Y = 0; Z = 0;
        #10 X=0; Y=0; Z=1;
        #10 X=0; Y=1; Z=0;
        #10 X=0; Y=1; Z=1;
        #10 X=1; Y=0; Z=0;
        #10 X=1; Y=0; Z=1;
        #10 X=1; Y=1; Z=0;
        #10 X=1; Y=1; Z=1;

        #10 $finish;  
    end

endmodule

