
module full_adder_df(a, b, ci, s, co);

input [3:0] a, b;
input ci;
output [3:0] s;
output co;
// won't work for multi bit only work for  1 bit
/*
assign s = a^b^ci;
assign co = (a&b) | (b&ci) | (ci&a);
*/

assign {co, s} = a +b + ci;

endmodule
