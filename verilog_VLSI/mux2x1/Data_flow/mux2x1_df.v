

module mux2x1(i0, i1, s, y);

input [4:0] i0, i1;
input s;
output [4:0] y;

//assign y = s ? i1:i0;

assign y = (i0&{5{~s}}) | (i1&{5{s}});

endmodule