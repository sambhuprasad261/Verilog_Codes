
module full_adder_func(a, b, cin, s, co);

parameter WIDTH = 4;

input [WIDTH-1:0] a, b;
input cin;
output [WIDTH-1:0] s;
output co;

assign {co, s} = a+b+cin;


endmodule