`include "comp_1bit.v"

module comp_struc(a, b, gt, eq, ls);

input [2:0] a, b;

output gt, eq, ls;

comp_1bit u0(.a(a[2]), .b(b[2]), .gt(gt2), .eq(eq2), .ls(ls2));
comp_1bit u1(.a(a[1]), .b(b[1]), .gt(gt1), .eq(eq1), .ls(ls1));
comp_1bit u2(.a(a[0]), .b(b[0]), .gt(gt0), .eq(eq0), .ls(ls0));

and(n1, eq2, gt1);
and(n2, eq2, eq1, gt0);
or(gt, gt2, n1, n2);

and(eq, eq1, eq2, eq0);

and(n3, eq2, ls1);
and(n4, eq2, eq1, ls0);
or(ls, ls2, n3, n4);

endmodule