module clock_divider(
    input clk,
    input reset,
    output reg slow_clk
);

reg [25:0] counter;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        counter <= 0;
        slow_clk <= 0;
    end
    else
    begin
        if(counter == 50)   
        begin
            counter <= 0;
            slow_clk <= ~slow_clk;
        end
        else
            counter <= counter + 1;
    end
end

endmodule
