`timescale 1ns/1ps

module tb_carry_look_ahead_16bit;

    // Inputs
    reg  [15:0] x, y;
    reg  cin;

    // Outputs
    wire [15:0] sum;
    wire cout;

    // Instantiate 16-bit CLA
    carry_look_ahead_16bit uut (
        .x(x),
        .y(y),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin

        x = 16'b0;
        y = 16'b0;
        cin = 0;

        #10 x = 16'h0001; y = 16'h0001; cin = 0;
        #10 x = 16'h00FF; y = 16'h0001; cin = 0;
        #10 x = 16'h0F0F; y = 16'h00F0; cin = 0;

        #10 $stop;   // stop simulation to view waveform

    end

endmodule
