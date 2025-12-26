`include "half_sub_behav.v"
module tb_b;

reg p,q;
wire d;
wire b;
integer seed;
half_sub_behav dut (.p(p), .q(q), .d(d), .b(b));

initial begin
seed = 543;
repeat(10) begin
p = $random(seed);
q = $random(seed);
#1;
$display("a = %b, b = %b, d = %b, b = %b", p, q, d, b);
end
end

endmodule
