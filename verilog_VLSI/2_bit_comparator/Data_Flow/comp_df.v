

module comp_df(a, b, gt, ls, eq);

input [1:0] a, b;

output gt, ls, eq;
//method1:-

//assign {gt, ls, eq} = (a > b) ? 3'b100 : (a < b) ? 3'b010 : (a == b) ? 3'b001 : 3'bxxx;

// method2

assign gt = ((a[1] > b[1]) || ((a[1] == b[1]) && (a[0] > b[0])));
assign eq = ((a[1] == b[1]) && (a[0] == b[0]));
assign ls =((a[1] < b[1]) || ((a[1] == b[1]) && (a[0] < b[0])));

endmodule