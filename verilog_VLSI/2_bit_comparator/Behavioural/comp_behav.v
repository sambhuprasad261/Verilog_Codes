
module comp_behav(a, b, gt, ls, eq);

input [1:0] a, b;

output reg gt, ls, eq;

always @(*) begin

gt = 0;
ls = 0;
eq = 0;

if(a<b) ls = 1;
else if(a>b) gt = 1;
else if(a==b) eq = 1;


end

endmodule