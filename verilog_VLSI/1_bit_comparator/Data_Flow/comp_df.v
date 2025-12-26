

module comp_df(a, b, gt, ls, eq);

input a, b;

output gt, ls, eq;
//method1:-

//assign {gt, ls, eq} = (a > b) ? 3'b100 : (a < b) ? 3'b010 : (a == b) ? 3'b001 : 3'bxxx;

// method2

assign gt = a&~b;
assign ls = ~a&b;
assign eq = ~(a^b);

endmodule