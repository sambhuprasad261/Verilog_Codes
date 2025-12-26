
`include "full_adder_struc.v"
module tb_s;

reg a, b, ci;
wire s, co;
integer seed;
full_adder_struc dut (.a(a), .b(b), .ci(ci), .s(s), .co(co));

initial begin
seed = 567;
repeat(10) begin
a = $random(seed);
b = $random(seed);
ci = $random(seed);
#1;
$display("[%0t] a = %0b, b = %0b, ci = %0b, s = %0b, co = %0b",$time, a, b, ci, s, co);
end
end

endmodule
