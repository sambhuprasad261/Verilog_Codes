

`include "mux8x1_df.v"
module tb_d;

reg i0,i1,i2,i3,i4,i5,i6,i7;
reg s0,s1,s2;
wire y;
integer seed;

mux8x1_df dut (i0,i1,i2,i3,i4,i5,i6,i7, s0,s1,s2,y);

initial begin
seed = 5834870;
repeat(10) begin
// the random generate bit are 32 so lsb of 4 bits take i and last 4 bits of 
//{s, i} = $random(seed);
{i0,i1,i2,i3,i4,i5,i6,i7,s0,s1,s2} = $random(seed);

#1;
//$display("The random generated input is %0b",inp);
$display("[%0t] i0 = %b,i1 = %b,i2 = %b,i3 = %b,i4 = %b,i5 = %b,i6 = %b,i7 = %b, s0 = %b,s1 = %b,s2 = %b, y = %b",$time, i0,i1,i2,i3,i4,i5,i6,i7, s0,s1,s2, y);
$display("");
end

end

endmodule