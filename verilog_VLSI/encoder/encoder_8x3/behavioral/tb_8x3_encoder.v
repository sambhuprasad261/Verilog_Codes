`include "encode_8x1.v"
module tb_b;

reg [7:0] i;
wire [2:0] o;
wire v;
integer seed;

encode_8x1 dut(.i(i), .o(o), .v(v));

initial begin
seed = 60;
/*
$monitor("input = %b, output = %b, valid = %b", i, o, v);
repeat(20) begin

i = $random(seed);
end
*/
$monitor("input = %b, output = %b, valid = %b", i, o, v);

i = 8'b1000_0000;
#1;
i = 8'b0000_1000;

#1;

end
endmodule