//`include "full_addr_inst.v"
module tb_I;

reg [3:0] a, b;
reg cin;
wire [3:0] s;
wire co;

four_bit_FA dut (.a(a), .b(b), .cin(cin), .s(s), .co(co));
integer seed = 783482;

initial begin
repeat(10) begin
a = $random(seed);
b = $random(seed);
cin = $random(seed);
#1;

$display("[%0t] a = %b (%0d), b = %b (%0d), cin = %b, s = %b (%0d), c0 = %b", $time, a, a, b, b, cin, s, s, co);
end
end

endmodule
