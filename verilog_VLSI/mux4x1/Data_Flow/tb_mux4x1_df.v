
`include "mux4x1_df.v"
module tb_d;

reg [3:0] i;
reg [1:0] s;
wire y;
integer seed;

mux4x1_df dut (.i(i), .s(s), .y(y));

initial begin
seed = 5834870;
repeat(10) begin
// the random generate bit are 32 so lsb of 4 bits take i and last 4 bits of 
//{s, i} = $random(seed);

i = $random(seed);
s = $random(seed);
#2;
//$display("The random generated input is %0b",inp);
$display("[%0t] i = %b, s = %b, y = %b",$time, i, s, y);

end

end

endmodule
