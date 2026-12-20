module updown_counter #(    parameter MAX = 9999)(
    input clk,
    input reset,
    input enable,
    input up_down,
    output reg [13:0] count,
    output reg terminal_count
);
always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        count <= 0;
        terminal_count <= 0;
    end
    else if(enable)
    begin
        terminal_count <= 0;
        if(up_down == 1'b0)   // UP
        begin
            if(count == MAX)
            begin
                count <= 0;
                terminal_count <= 1;
            end
            else
                count <= count + 1;
        end
        else                  // DOWN
        begin
            if(count == 0)
            begin
                count <= MAX;
                terminal_count <= 1;
            end
            else
                count <= count - 1;
        end
    end
end
endmodule
