`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    01:18:03 05/06/2026 
// Design Name: 
// Module Name:    debouncer 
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


module debouncer(
    input clk,
    input rst,
    input noisy_btn,
    output reg clean_btn
);

    reg [15:0] cnt;
    reg sample;

    // simulation-friendly delay
    localparam STABLE_LIMIT = 20;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt <= 0;
            clean_btn <= 0;
            sample <= 0;
        end
        else begin

            if (noisy_btn == sample) begin
                if (cnt < STABLE_LIMIT)
                    cnt <= cnt + 1;
                else
                    clean_btn <= sample;   // accept stable input
            end
            else begin
                sample <= noisy_btn;  // new change detected
                cnt <= 0;             // restart checking
            end

        end
    end

endmodule