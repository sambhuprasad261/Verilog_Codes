

module comp_struc(a, b, gt, ls, eq);

input a, b;

output gt, ls, eq;

not(n1, a);
not(n2,b);
and(gt, a,n2);
and(ls, n1, b);
xnor(eq, a,b);

endmodule