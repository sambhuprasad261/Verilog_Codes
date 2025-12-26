
module four_bit_FA(a, b, cin, s, co);

input [3:0] a, b;
output [3:0] s;
input cin;
output co;
wire n1, n2, n3;

full_adder u0(.cin(cin), .s(s[0]), .a(a[0]), .b(b[0]), .co(n1));
full_adder u1(.cin(n1), .s(s[1]), .a(a[1]), .b(b[1]), .co(n2));
full_adder u2(.cin(n2), .s(s[2]), .a(a[2]), .b(b[2]), .co(n3));
full_adder u3(.cin(n3), .s(s[3]), .a(a[3]), .b(b[3]), .co(co));




endmodule