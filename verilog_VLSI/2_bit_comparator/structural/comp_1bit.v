

module comp_1bit(a, b, gt, ls, eq);

input a, b;

output gt, ls, eq;
//method1:-

//assign {gt, eq, ls} = (a > b) ? 3'b100 : (a < b) ? 3'b001 : (a == b) ? 3'b010 : 3'bxxx;

// method2

assign gt = a&~b;
assign eq = ~(a^b);
assign ls = ~a&b;

endmodule