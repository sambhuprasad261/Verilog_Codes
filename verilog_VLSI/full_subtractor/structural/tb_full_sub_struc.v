
`include "full_sub_struc.v"

module tb_s;

reg p,q, bin;
wire d;
wire bo;
integer seed;
full_sub_struc dut (.a(p), .b(q), .bin(bin), .d(d), .bo(bo));

initial begin
seed = 543;
repeat(10) begin
p = $random(seed);
q = $random(seed);
bin = $random(seed);
#1;
$display("a = %b, b = %b, bin = %b, d = %b, bo = %b", p, q, bin, d, bo);
end
end

endmodule
