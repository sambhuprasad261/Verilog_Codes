module full_adder_struc(a, b, ci, s, co);

input a, b, ci;
output s, co;

xor(n1, a, b);
and(n2, a, b);
xor(s, n1, ci);
and(n3, n1, ci);
or(co, n3, n2);

endmodule
