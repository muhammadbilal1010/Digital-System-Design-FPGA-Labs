`timescale 1ns/1ps

module tb_bcd_converter;

reg [9:0] Binary;
wire [3:0] Hundreds;
wire [3:0] Tens;
wire [3:0] Ones;

bcd_converter uut (
    .Binary(Binary),
    .Hundreds(Hundreds),
    .Tens(Tens),
    .Ones(Ones)
);

initial begin
    Binary = 10'd106; #10;
    Binary = 10'd999; #10;
    Binary = 10'd1023; #10;
    $finish;
end

endmodule

