module carry_look_ahead_16bit (
    input  [15:0] x, y,
    input  cin,
    output [15:0] sum,
    output cout
);

    wire [15:0] p, g;
    wire [16:0] c;

    assign p = x ^ y;  
    assign g = x & y;     

    assign c[0] = cin;

    genvar i;
    generate
        for(i = 0; i < 16; i = i + 1) 
        begin : CLA
            assign c[i+1] = g[i] | (p[i] & c[i]);
        end
    endgenerate

    assign sum  = p ^ c[15:0];
    assign cout = c[16];

endmodule
