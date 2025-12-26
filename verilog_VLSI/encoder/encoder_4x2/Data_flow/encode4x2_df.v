
module encode4x2_df(i, o, v);

input [3:0] i;
output v;
output [1:0] o;


assign v = (~i[3]&~i[2]&(i[1]^i[0])) |(~i[1]&~i[0]&(i[3]^i[2]));
assign o[1] = v&(i[2] + i[3]);
assign o[0] = v&(i[1] + i[3]);

/*
assign v = (~i[3]&~i[2]&(i[1]^i[0])) |(~i[1]&~i[0]&(i[3]^i[2]));

assign n1 = i[2] + i[3];
assign n2 = i[1] + i[3];

assign o[1:0] = (v==0) ? 2'bxx : (v == 1) ? i[2] + i[3] : i[1] + i[3];
*/

endmodule