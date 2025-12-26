`include "mux8x1_struc.v"

module tb_s;

reg [7:0] i;
reg [2:0] s;
wire y;
integer seed;
mux8x1_struc dut(.i(i), .s(s), .y(y));
initial begin
seed = 2312;
repeat (10) begin
//{i, s} = $random(seed);
i = $random(seed);
s = $random(seed);
#1;
$display("[%0t] i = %b, s = %b, y = %b", $time, i, s, y);
$display("");
end

end

endmodule
