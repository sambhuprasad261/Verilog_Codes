
`include "full_adder_behav.v"
module tb_b;

reg [3:0] a, b;
reg ci;
wire [3:0] s;
wire co;
integer seed;
full_adder_behav dut (a, b, ci, s, co);

initial begin
seed = 567;
repeat(10) begin
a = $random(seed);
b = $random(seed);
ci = $random(seed);
#1;
$display("[%0t] a = %b, b = %b, ci = %b, s = %b, co = %b",$time, a, b, ci, s, co);
end
end

endmodule