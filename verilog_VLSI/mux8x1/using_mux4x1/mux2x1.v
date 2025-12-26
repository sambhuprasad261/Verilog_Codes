
module mux2x1(i0, i1, s, y);

input i0, i1;
input s;
output y;

assign y = (i0&~s) | (i1&s);

endmodule