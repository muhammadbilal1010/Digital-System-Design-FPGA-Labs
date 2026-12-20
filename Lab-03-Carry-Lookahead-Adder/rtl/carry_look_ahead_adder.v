module carry_look_ahead_adder(x,y,cin,sum,cout);

	input  [3:0] x,y;
	input  cin;
	output [3:0] sum;
	output cout;
	
	wire [3:0] p, g;
	wire [3:0] c;
	
	// Propagate and Generate
	assign p = x ^ y;
	assign g = x & y;

	// Carry Lookahead Logic
	assign c[0] = g[0] | (p[0] & cin);
	assign c[1] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & cin);
	assign c[2] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) 
                            | (p[2] & p[1] & p[0] & cin);
	assign c[3] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) 
                            | (p[3] & p[2] & p[1] & g[0]) 
                            | (p[3] & p[2] & p[1] & p[0] & cin);
									
	// Sum Logic
	assign sum[0] = p[0] ^ cin;
	assign sum[1] = p[1] ^ c[0];
	assign sum[2] = p[2] ^ c[1];
	assign sum[3] = p[3] ^ c[2];
	
	assign cout = c[3];

endmodule