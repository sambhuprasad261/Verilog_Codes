module half_sub_df(p, q, d, b);

input p, q;
output d;
output b;

assign d = p ^ q;
assign b = ~(p)&q;

endmodule
