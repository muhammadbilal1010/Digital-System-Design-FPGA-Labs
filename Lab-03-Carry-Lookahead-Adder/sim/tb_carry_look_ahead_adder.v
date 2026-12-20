`timescale 1ns/1ps

module carry_look_ahead_adder_tb;

	// Inputs
	reg  [3:0] x, y;
	reg  cin;

	// Outputs
	wire [3:0] sum;
	wire cout;

	carry_look_ahead_adder uut (
		.x(x),
		.y(y),
		.cin(cin),
		.sum(sum),
		.cout(cout)
	);

	initial begin
		x = 0; 
		y = 0; 
		cin = 0;
                #10 x = 4'b0001; y = 4'b0010; cin = 0;
		#10 x = 4'b0011; y = 4'b0101; cin = 0;
		#10 x = 4'b0011; y = 4'b0101; cin = 1;
		#10 $stop;   
		
	end

endmodule
