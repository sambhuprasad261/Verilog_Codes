`include "mux2x1.v"
`include "mux_4x1.v"
module mux8x1_struc(i, s, y);

input [7:0] i;
input [2:0] s;
output y;

mux4x1 u0(.i(i[3:0]), .s(s[1:0]), .y(n1));

mux4x1 u1(.i(i[7:4]), .s(s[1:0]), .y(n2));

mux2x1 u2(.i({n2, n1}), .s(s[2]), .y(y));

endmodule