`include "full_adder_df.v"
module tb_d;

reg [3:0] a, b;
reg ci;
wire [3:0] s;
wire co;
integer seed;

full_adder_df dut (a, b, ci, s, co);

initial begin
seed = 400123;
repeat(10) begin
a = $random(seed);
b = $random(seed);
ci = $random(seed);
#1;
$display("[%0t] a = %b, b = %b, ci = %b, s = %b, co = %b",$time, a, b, ci, s, co);
end
end

endmodule
