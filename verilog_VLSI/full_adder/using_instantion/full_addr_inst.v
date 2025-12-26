//`include "half_adder.v"
module full_adder(a, b, cin, s, co);

input a, b, cin;
output s, co;

wire n1, n2, n3;

//name by position
//half_adder u0 (a, b, n1, n2);

//name by instance
half_adder u0 (.a(a), .b(b), .s(n1), .c(n2));
half_adder u1(.a(n1), .b(cin), .s(s), .c(n3));

or(co, n3, n2);

endmodule