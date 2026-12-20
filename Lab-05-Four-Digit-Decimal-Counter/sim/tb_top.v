module tb_top;
reg clk;
reg reset;
reg enable;
reg up_down;
wire [6:0] seg;
wire [3:0] an;
top_module uut(
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .up_down(up_down),
    .seg(seg),
    .an(an)
);
always #10 clk = ~clk;
initial
begin
    clk = 0;
    reset = 1;
    enable = 0;
    up_down = 0;

    #50;
    reset = 0;
    enable = 1;

    #500;
    up_down = 1;

    #500;
    enable = 0;

    #200;

    $stop;
end

endmodule
