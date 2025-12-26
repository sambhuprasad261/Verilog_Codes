
`include "comp_1bit.v"
module comp_df(a, b, gt, ls, eq);

input [2:0] a, b;

output gt, ls, eq;
//method1:-

//assign {gt, ls, eq} = (a > b) ? 3'b100 : (a < b) ? 3'b010 : (a == b) ? 3'b001 : 3'bxxx;

// method2
/*
assign gt = ((a[2] > b[2]) || ((a[2] == b[2]) && (a[1] > b[1])) || ((a[2] == b[2]) && (a[1] == b[1]) && (a[0] > b[0])));
assign eq = ((a[2] == b[2]) && (a[1] == b[1]) && (a[0] == b[0]));
assign ls = ((a[2] < b[2]) || ((a[2] == b[2]) && (a[1] < b[1])) || ((a[2] == b[2]) && (a[1] == b[1]) && (a[0] < b[0])));
*/

// method 3:- using 1bit instansiation

comp_1bit u0(.a(a[2]), .b(b[2]), .gt(gt2), .eq(eq2), .ls(ls2));
comp_1bit u1(.a(a[1]), .b(b[1]), .gt(gt1), .eq(eq1), .ls(ls1));
comp_1bit u2(.a(a[0]), .b(b[0]), .gt(gt0), .eq(eq0), .ls(ls0));

assign gt = ((gt2) || (eq2 && gt1) || (eq2 && eq1 && gt0));
assign eq = (eq2 && eq1 && eq0);
assign ls = ((ls2) || (eq2 && ls1) || (eq2 && eq1 && ls0));

endmodule