module half_sub_struc (p, q, d, b);

input p, q;
output d, b;

wire n1;
xor(d, p, q);
not(n1,p);
and(b, n1, q);

endmodule
