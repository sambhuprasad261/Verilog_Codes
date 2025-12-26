
/*

module encode4x2_struc(i, o, v);

input [3:0] i;
output v;
output [1:0] o;
wire n1, n2;


or(v, i[1], i[2], i[3], i[0]);

or(n1, i[3], i[2]);
and(o[1], n1, v);

or(n2, i[3], i[2]);
and(o[0], n2, v);

endmodule
*/

module encode4x2_struc (
    input [3:0] i,       // 4-bit input
    output [1:0] o,      // 2-bit binary output
    output v             // Valid bit
);

    wire not_i3, not_i2, not_i1, not_i0;
    wire t0, t1, t3, t4, t5, t6;

    // NOT gates for inputs
    not (not_i3, i[3]);
    not (not_i2, i[2]);
    not (not_i1, i[1]);
    not (not_i0, i[0]);
 
xor(to, i[1], i[0]);
and(t2, not_i3, not_i2,to);
xor(t1, i[2], i[3]);
and(t4, not_i1, not_i0,t1);
or(v, t2, t4);

    // Output bit o[1] = i[3] | i[2]
    or (t5, i[3], i[2]);
and(o[1], t5, v);
    // Output bit o[0] = i[3] | i[1]
    or (t6, i[3], i[1]);
and(o[0], t6, v);

endmodule
