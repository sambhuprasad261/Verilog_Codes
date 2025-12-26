`include "comp_behav.v"
module tb_b;

reg [2:0] a,b;
wire gt, ls, eq;
integer seed;
comp_behav dut (.a(a), .b(b), .gt(gt), .ls(ls), .eq(eq));

initial begin
seed = 675;
$monitor("a = %b, b= %b, gt = %b, ls = %b, eq = %b", a, b, gt, ls, eq);
repeat(10) begin

{a, b} = $random(seed);
#1;
end

end

endmodule