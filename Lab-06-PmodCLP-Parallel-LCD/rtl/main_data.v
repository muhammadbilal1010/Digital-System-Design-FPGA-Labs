`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:05:08 12/23/2016 
// Design Name: 
// Module Name:    main_data 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module main_data(sw0,
    btnr,
    CLK,
    JA,
	 JB
    );

input btnr,sw0;								// use BTNR as reset input
    input CLK;									// 100 MHz clock input
	reg	[7:0]data;
   //lcd input signals
   //signal on connector JA
    output [7:0] JA;							//output bus, used for data transfer (DB)
   // signal on connector JB
   //JB[4]register selection pin  (RS)
   //JB[5]selects between read/write modes (RW)
   //JB[6]enable signal for starting the data read/write (E)
    output [6:4] JB;
	 
always@(	 sw0)
begin 
if(sw0)
 data=16'h4F;
 else
 data=16'hF4;
 end
 

PmodCLP m1(data,btnr,CLK,JA,JB);
endmodule
