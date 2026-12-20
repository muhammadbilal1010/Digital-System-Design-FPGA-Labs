module display_controller(
    input clk,reset,
    input [3:0] thousands,
    input [3:0] hundreds,
    input [3:0] tens,
    input [3:0] ones,
    output reg [3:0] an,
    output [6:0] seg
);
reg [1:0] sel;
reg [3:0] digit;
reg [15:0] refresh_counter;
bcd_to_7seg decoder(
    .bcd(digit),
    .seg(seg)
);

// refresh counter
always @(posedge clk)
begin
    refresh_counter <= refresh_counter + 1;
end

always @(posedge refresh_counter[15] or posedge reset)
begin
    if(reset)
        sel <= 0;
    else
        sel <= sel + 1;
end

always @(*)
begin
    case(sel)
        2'b00:
        begin
            an = 4'b1110;
            digit = ones;
        end

        2'b01:
        begin
            an = 4'b1101;
            digit = tens;
        end

        2'b10:
        begin
            an = 4'b1011;
            digit = hundreds;
        end

        2'b11:
        begin
            an = 4'b0111;
            digit = thousands;
        end
    endcase
end

endmodule
