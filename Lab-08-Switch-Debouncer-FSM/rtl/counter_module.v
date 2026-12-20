`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:22:07 04/22/2026 
// Design Name: 
// Module Name:    counter_module 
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
module counter_module(
    input clk,
    input rst,
    input btn,
    output reg [3:0] counter
);

    wire clean_btn;
    reg btn_d;

    debouncer DB (
        .clk(clk),
        .rst(rst),
        .noisy_btn(btn),
        .clean_btn(clean_btn)
    );

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            btn_d <= 0;
        end
        else begin
            btn_d <= clean_btn;

            // rising edge detection
            if (clean_btn == 1 && btn_d == 0)
                counter <= counter + 1;
        end
    end

endmodule