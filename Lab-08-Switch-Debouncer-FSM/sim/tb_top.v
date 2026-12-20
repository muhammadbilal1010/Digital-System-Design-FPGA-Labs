`timescale 1ns / 1ps

module tb_top;

    reg clk;
    reg rst;
    reg btn;
    wire [6:0] seg;

    top_module DUT (
        .clk(clk),
        .rst(rst),
        .btn(btn),
        .seg(seg)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        btn = 0;

        #20 rst = 0;

        
        #10 btn = 1;
        #10 btn = 0;
        #10 btn = 1;
        #10 btn = 0;
        #10 btn = 1;

        #500;

        btn = 0;

        #500;
        // VALID PRESS 1
        btn = 1;
        #500;
        btn = 0;

        #500;
        // VALID PRESS 2
        btn = 1;
        #500;
        btn = 0;

        #500;

        $stop;
    end

endmodule