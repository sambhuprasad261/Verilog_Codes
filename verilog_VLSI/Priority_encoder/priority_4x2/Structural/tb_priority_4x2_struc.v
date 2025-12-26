
`include "priority_4x2_struc.v"
module tb_s;

reg [3:0] i;
wire v;
wire [1:0] o;
integer seed;
priority_4x2_struc dut(.i(i), .o(o), .v(v));

initial begin
$monitor("[%0t] i = %b, o = %b, v = %b", $time, i, o, v);
{i[3], i[2], i[1], i[0]} = 4'b0000;
#1;

{i[3], i[2], i[1], i[0]} = 4'b0001;
#1;

{i[3], i[2], i[1], i[0]} = 4'b0010;
#1;

{i[3], i[2], i[1], i[0]} = 4'b0011;
#1;

{i[3], i[2], i[1], i[0]} = 4'b0100;
#1;

{i[3], i[2], i[1], i[0]} = 4'b0101;
#1;

{i[3], i[2], i[1], i[0]} = 4'b0110;
#1;

{i[3], i[2], i[1], i[0]} = 4'b0111;
#1;

{i[3], i[2], i[1], i[0]} = 4'b1000;
#1;

{i[3], i[2], i[1], i[0]} = 4'b1001;
#1;

{i[3], i[2], i[1], i[0]} = 4'b1010;
#1;

{i[3], i[2], i[1], i[0]} = 4'b1011;
#1;

{i[3], i[2], i[1], i[0]} = 4'b1100;
#1;

{i[3], i[2], i[1], i[0]} = 4'b1101;
#1;

{i[3], i[2], i[1], i[0]} = 4'b1110;
#1;

{i[3], i[2], i[1], i[0]} = 4'b1111;
#1;

$display("The random input are:");
seed = 165;
repeat(10) begin

i = $random(seed);
#1;
end
end

endmodule
