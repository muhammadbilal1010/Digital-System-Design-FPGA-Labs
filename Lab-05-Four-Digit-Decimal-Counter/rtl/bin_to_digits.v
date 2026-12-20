module bin_to_digits(
    input [13:0] count,
    output reg [3:0] thousands,
    output reg [3:0] hundreds,
    output reg [3:0] tens,
    output reg [3:0] ones
);

integer temp;

always @(*)
begin
    temp = count;

    thousands = temp / 1000;
    temp = temp % 1000;

    hundreds = temp / 100;
    temp = temp % 100;

    tens = temp / 10;
    ones = temp % 10;
end

endmodule
