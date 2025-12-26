//`include "full_addr_inst.v"
module tb_I;

reg a, b, cin;
wire s, co;

full_adder dut (.a(a), .b(b), .cin(cin), .s(s), .co(co));
integer seed = 56;

initial begin
repeat(10) begin
a = $random(seed);
b = $random(seed);
cin = $random(seed);
#1;

$display("[%0t] a = %0b, b = %0b, cin = %0b, s = %0b, c0 = %0b", $time, a, b, cin, s, co);
end
end

endmodule
