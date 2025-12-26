
module priority_4x2_df(i, o, v);

input [3:0] i;
output v;
output[1:0] o;

assign o[1] = i[3] | i[2];
assign o[0] = i[3] | (i[1] & (~i[2]));
assign v = i[3] | i[2] | i[1] | i[0];

endmodule