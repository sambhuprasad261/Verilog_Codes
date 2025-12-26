`include "mux8x1.v"

module tb;

reg [7:0] i;
reg [2:0] s;
wire y;
integer seed;
mux8x1 dut(.i(i), .s(s), .y(y));
initial begin
seed = 231200;
repeat (10) begin
{i, s} = $random(seed);
#1;
$display("[%0t] i = %b, s = %b, y = %b", $time, i, s, y);
end

end

endmodule
