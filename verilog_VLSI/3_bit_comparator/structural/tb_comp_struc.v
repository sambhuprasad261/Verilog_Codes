
`include "comp_struc.v"
module tb_b;

reg [2:0] a,b;
wire gt, ls, eq;
integer seed;
comp_struc dut (.a(a), .b(b), .gt(gt), .ls(ls), .eq(eq));

initial begin
seed = 7;
$monitor("a = %b, b= %b, gt = %b, eq = %b, ls = %b", a, b, gt, eq, ls);
repeat(10) begin

{a, b} = $random(seed);
#1;
end

end

endmodule
