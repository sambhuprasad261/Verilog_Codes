`include "full_adder_func.v"
module tb;

parameter WIDTH = 4;

reg [WIDTH-1:0] a, b;
reg cin;
wire [WIDTH-1:0] s;
wire co;
reg [WIDTH-1:0] expected_s;
reg expected_co;
integer seed;

full_adder_func #(.WIDTH(WIDTH)) dut (.a(a), .b(b), .cin(cin), .s(s), .co(co));

initial begin
seed = 345;
repeat(10) begin

a = $random(seed);
b = $random(seed);
cin = $random(seed)%2;
{expected_co, expected_s} = fa(a, b, cin);
#1;

if (s == expected_s)
$display("[%0t] pass: a = %b(%0d), b = %b(%0d), cin = %b, s = %b(%0d), co = %b",$time, a, a, b, b, cin, s, s, co);
else
$display("[%0t] fail: a = %b(%0d), b = %b(%0d), cin = %b, s = %b(%0d), co = %b",$time, a, a, b, b, cin, s, s, co);
end

end

function reg [WIDTH+1:0] fa(input reg [WIDTH-1:0] p, input reg [WIDTH-1:0] q, input reg cin);

begin

fa = a+b+cin;

end

endfunction

endmodule