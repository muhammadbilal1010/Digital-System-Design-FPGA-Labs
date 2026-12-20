module top_module(
    input clk,reset,enable,up_down,
    output [6:0] seg,
    output [3:0] an );
wire slow_clk;
wire [13:0] count;
wire tc;
wire [3:0] thousands;
wire [3:0] hundreds;
wire [3:0] tens;
wire [3:0] ones;
clock_divider cd(
    .clk(clk),
    .reset(reset),
    .slow_clk(slow_clk) );
updown_counter counter(
    .clk(slow_clk),
    .reset(reset),
    .enable(enable),
    .up_down(up_down),
    .count(count),
    .terminal_count(tc));
bin_to_digits conv(
    .count(count),
    .thousands(thousands),
    .hundreds(hundreds),
    .tens(tens),
    .ones(ones));
display_controller display(
    .clk(clk),
    .reset(reset),
    .thousands(thousands),
    .hundreds(hundreds),
    .tens(tens),
    .ones(ones),
    .an(an),
    .seg(seg));
endmodule
