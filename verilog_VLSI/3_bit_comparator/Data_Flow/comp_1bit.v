module comp_1bit(a, b, gt, ls, eq);

input a,b;
output gt, eq, ls;

assign gt = a&~b;
assign eq = ~(a^b);
assign ls = ~a&b;

endmodule
