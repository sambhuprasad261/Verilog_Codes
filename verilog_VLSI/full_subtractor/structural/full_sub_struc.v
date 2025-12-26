
module full_sub_struc(a, b, bin,d, bo);

input a, b, bin;
output d, bo;

wire n1, n2, n3, n4, n5;
xor(n1, a, b);
xor(d, n1,bin);

not(n2, a);
not(n3, n1);
and(n4, n2, b);
and(n5, n3, bin);
or(bo, n4, n5);

endmodule