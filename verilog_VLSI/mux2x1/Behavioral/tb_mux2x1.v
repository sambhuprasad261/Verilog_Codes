`include "mux2x1.v"
module tb_b;

reg [4:0] i0, i1;
reg s;
wire [4:0] y;

mux2x1 dut(.i0(i0), .i1(i1), .s(s), .y(y));
integer seed = 231201;

initial begin
repeat(10) begin
i0 = $random(seed);

i1 = $random(seed);

s = $random(seed);

#1
$display("The random value of i0 = %0d",i0);
$display("The random value of i1 = %0d",i1);
$display("The select is s = %0b, output is %0d", s, y);

end
end

endmodule