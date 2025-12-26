`include "full_adder_gen.v"
module tb_g;

//parameter WIDTH_TB = 40;
// define method
`define WIDTH_TB;

reg [`WIDTH_TB-1:0] a, b;
reg cin;
wire[`WIDTH_TB-1:0] s;
wire co;
integer seed;

//full_adder_gen #(.WIDTH(WIDTH_TB)) dut (.a(a), .b(b), .cin(cin), .s(s), .co(co));
full_adder_gen dut (.a(a), .b(b), .cin(cin), .s(s), .co(co));

defparam dut.WIDTH = `WIDTH_TB;

initial begin
seed = 5;
repeat(10) begin
//32 bit random number
//{a, b, cin} = $random(seed);
{a,b,cin} = {$random(seed), $random(seed), $random(seed)};
#1;
$display("[%0t] a = %b(%0d), b = %b(%0d), cin = %b, s = %b(%0d), co = %b, sum = [%b]%0d",$time, a, a, b, b, cin, s, s, co, {co, s}, {co, s});
end

end

endmodule