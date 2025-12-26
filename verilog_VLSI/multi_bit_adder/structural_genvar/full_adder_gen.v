`include "full_adder_bit.v"
module full_adder_gen(a, b, cin, s, co);

parameter WIDTH = 8;
//define method(compiler directives)

input [WIDTH-1:0] a, b;
input cin;
output[WIDTH-1:0] s;
output co;
wire [WIDTH:0] n;

assign n[0] = cin;
assign co = n[WIDTH];

genvar i;
generate 

for(i = 0; i < WIDTH; i= i+1)begin

full_adder u(a[i], b[i], n[i], s[i], n[i+1]);

end

endgenerate

endmodule