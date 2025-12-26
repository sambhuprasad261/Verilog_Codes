
module priority_4x2_struc(i, o, v);

input [3:0] i;
output v;
output [1:0] o;

wire n1, n2, n3, n4;

not(n1, i[2]);
or(o[1], i[3], i[2]);
and(n2, i[1], n1);
or(o[0], i[3], n2);
or(n3, i[0], i[1]);
or(n4, i[2], i[3]);
or(v, n3, n4);

endmodule
