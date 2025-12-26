`include "comp_1bit.v"

module comp_struc(a, b, gt, eq, ls);

input [1:0] a, b;

output gt, eq, ls;

comp_1bit u0(.a(a[1]), .b(b[1]), .gt(n1), .eq(n2), .ls(n3));

comp_1bit u1(.a(a[0]), .b(b[0]), .gt(n4), .eq(n5), .ls(n6));

and(n7, n4, n2);
or(gt, n1, n7);

and(eq, n2, n5);

and(n8, n5, n3);
or(ls, n8, n6);

endmodule